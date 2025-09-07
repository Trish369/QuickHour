-- Enable necessary extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Create custom types
CREATE TYPE event_status AS ENUM ('draft', 'published', 'cancelled');
CREATE TYPE rsvp_status AS ENUM ('pending', 'accepted', 'declined', 'tentative');

-- Create profiles table (extends Supabase auth.users)
CREATE TABLE profiles (
  id UUID REFERENCES auth.users(id) ON DELETE CASCADE PRIMARY KEY,
  username TEXT UNIQUE,
  full_name TEXT,
  avatar_url TEXT,
  website TEXT,
  bio TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL
);

-- Create calendars table
CREATE TABLE calendars (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  name TEXT NOT NULL,
  description TEXT,
  color TEXT DEFAULT '#3B82F6',
  is_public BOOLEAN DEFAULT false,
  is_default BOOLEAN DEFAULT false,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL,

  -- Ensure only one default calendar per user
  CONSTRAINT unique_default_calendar UNIQUE (user_id, is_default) DEFERRABLE INITIALLY DEFERRED
);

-- Create events table
CREATE TABLE events (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  calendar_id UUID REFERENCES calendars(id) ON DELETE CASCADE NOT NULL,
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  title TEXT NOT NULL,
  description TEXT,
  location TEXT,
  start_time TIMESTAMP WITH TIME ZONE NOT NULL,
  end_time TIMESTAMP WITH TIME ZONE NOT NULL,
  is_all_day BOOLEAN DEFAULT false,
  timezone TEXT DEFAULT 'UTC',
  status event_status DEFAULT 'draft',
  is_recurring BOOLEAN DEFAULT false,
  recurrence_rule TEXT, -- RRULE format
  max_attendees INTEGER,
  tags TEXT[] DEFAULT '{}',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL,

  -- Ensure end time is after start time
  CONSTRAINT valid_time_range CHECK (end_time > start_time)
);

-- Create RSVPs table
CREATE TABLE rsvps (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  event_id UUID REFERENCES events(id) ON DELETE CASCADE NOT NULL,
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  status rsvp_status DEFAULT 'pending',
  guest_name TEXT,
  guest_email TEXT,
  message TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL,

  -- Ensure either user_id or guest info is provided
  CONSTRAINT rsvp_participant_check CHECK (
    (user_id IS NOT NULL) OR
    (guest_name IS NOT NULL AND guest_email IS NOT NULL)
  ),

  -- Unique RSVP per event per participant
  CONSTRAINT unique_rsvp_per_event UNIQUE (event_id, user_id),
  CONSTRAINT unique_guest_rsvp_per_event UNIQUE (event_id, guest_email)
);

-- Create calendar subscriptions table
CREATE TABLE calendar_subscriptions (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  calendar_id UUID REFERENCES calendars(id) ON DELETE CASCADE NOT NULL,
  subscriber_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL,

  -- Prevent self-subscription
  CONSTRAINT no_self_subscription CHECK (calendar_id != subscriber_id)
);

-- Create indexes for better performance
CREATE INDEX idx_events_calendar_id ON events(calendar_id);
CREATE INDEX idx_events_user_id ON events(user_id);
CREATE INDEX idx_events_start_time ON events(start_time);
CREATE INDEX idx_events_status ON events(status);
CREATE INDEX idx_rsvps_event_id ON rsvps(event_id);
CREATE INDEX idx_rsvps_user_id ON rsvps(user_id);
CREATE INDEX idx_calendars_user_id ON calendars(user_id);
CREATE INDEX idx_calendar_subscriptions_calendar_id ON calendar_subscriptions(calendar_id);
CREATE INDEX idx_calendar_subscriptions_subscriber_id ON calendar_subscriptions(subscriber_id);

-- Create updated_at trigger function
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = TIMEZONE('utc'::text, NOW());
  RETURN NEW;
END;
$$ language 'plpgsql';

-- Create triggers for updated_at
CREATE TRIGGER update_profiles_updated_at BEFORE UPDATE ON profiles FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_calendars_updated_at BEFORE UPDATE ON calendars FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_events_updated_at BEFORE UPDATE ON events FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_rsvps_updated_at BEFORE UPDATE ON rsvps FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Enable Row Level Security (RLS)
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE calendars ENABLE ROW LEVEL SECURITY;
ALTER TABLE events ENABLE ROW LEVEL SECURITY;
ALTER TABLE rsvps ENABLE ROW LEVEL SECURITY;
ALTER TABLE calendar_subscriptions ENABLE ROW LEVEL SECURITY;

-- RLS Policies for profiles
CREATE POLICY "Users can view their own profile" ON profiles
  FOR SELECT USING (auth.uid() = id);

CREATE POLICY "Users can update their own profile" ON profiles
  FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "Users can insert their own profile" ON profiles
  FOR INSERT WITH CHECK (auth.uid() = id);

-- RLS Policies for calendars
CREATE POLICY "Users can view their own calendars" ON calendars
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can view public calendars" ON calendars
  FOR SELECT USING (is_public = true);

CREATE POLICY "Users can create their own calendars" ON calendars
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own calendars" ON calendars
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can delete their own calendars" ON calendars
  FOR DELETE USING (auth.uid() = user_id);

-- RLS Policies for events
CREATE POLICY "Users can view events in their calendars" ON events
  FOR SELECT USING (
    auth.uid() = user_id OR
    calendar_id IN (
      SELECT id FROM calendars WHERE user_id = auth.uid()
    ) OR
    calendar_id IN (
      SELECT calendar_id FROM calendar_subscriptions WHERE subscriber_id = auth.uid()
    )
  );

CREATE POLICY "Users can create events in their calendars" ON events
  FOR INSERT WITH CHECK (
    auth.uid() = user_id AND
    calendar_id IN (
      SELECT id FROM calendars WHERE user_id = auth.uid()
    )
  );

CREATE POLICY "Users can update their own events" ON events
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can delete their own events" ON events
  FOR DELETE USING (auth.uid() = user_id);

-- RLS Policies for RSVPs
CREATE POLICY "Users can view RSVPs for events they can access" ON rsvps
  FOR SELECT USING (
    event_id IN (
      SELECT id FROM events WHERE
        auth.uid() = user_id OR
        calendar_id IN (
          SELECT id FROM calendars WHERE user_id = auth.uid()
        ) OR
        calendar_id IN (
          SELECT calendar_id FROM calendar_subscriptions WHERE subscriber_id = auth.uid()
        )
    )
  );

CREATE POLICY "Users can create RSVPs for accessible events" ON rsvps
  FOR INSERT WITH CHECK (
    auth.uid() = user_id AND
    event_id IN (
      SELECT id FROM events WHERE
        calendar_id IN (
          SELECT id FROM calendars WHERE user_id = auth.uid()
        ) OR
        calendar_id IN (
          SELECT calendar_id FROM calendar_subscriptions WHERE subscriber_id = auth.uid()
        )
    )
  );

CREATE POLICY "Users can update their own RSVPs" ON rsvps
  FOR UPDATE USING (auth.uid() = user_id);

-- RLS Policies for calendar subscriptions
CREATE POLICY "Users can view their subscriptions" ON calendar_subscriptions
  FOR SELECT USING (auth.uid() = subscriber_id);

CREATE POLICY "Users can create subscriptions" ON calendar_subscriptions
  FOR INSERT WITH CHECK (auth.uid() = subscriber_id);

CREATE POLICY "Users can delete their subscriptions" ON calendar_subscriptions
  FOR DELETE USING (auth.uid() = subscriber_id);

-- Function to create profile on user signup
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO public.profiles (id, full_name, avatar_url)
  VALUES (NEW.id, NEW.raw_user_meta_data->>'full_name', NEW.raw_user_meta_data->>'avatar_url');
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Trigger to create profile on user signup
CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

-- Function to create default calendar for new users
CREATE OR REPLACE FUNCTION public.create_default_calendar()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO public.calendars (user_id, name, description, is_default)
  VALUES (NEW.id, 'My Calendar', 'Default calendar', true);
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Trigger to create default calendar on profile creation
CREATE TRIGGER on_profile_created
  AFTER INSERT ON public.profiles
  FOR EACH ROW EXECUTE FUNCTION public.create_default_calendar();
