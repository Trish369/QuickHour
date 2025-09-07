export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export type Database = {
  public: {
    Tables: {
      calendars: {
        Row: {
          id: string
          user_id: string
          name: string
          description: string | null
          color: string
          is_public: boolean
          is_default: boolean
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          user_id: string
          name: string
          description?: string | null
          color?: string
          is_public?: boolean
          is_default?: boolean
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          user_id?: string
          name?: string
          description?: string | null
          color?: string
          is_public?: boolean
          is_default?: boolean
          created_at?: string
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "calendars_user_id_fkey"
            columns: ["user_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          }
        ]
      }
      calendar_subscriptions: {
        Row: {
          id: string
          calendar_id: string
          subscriber_id: string
          created_at: string
        }
        Insert: {
          id?: string
          calendar_id: string
          subscriber_id: string
          created_at?: string
        }
        Update: {
          id?: string
          calendar_id?: string
          subscriber_id?: string
          created_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "calendar_subscriptions_calendar_id_fkey"
            columns: ["calendar_id"]
            isOneToOne: false
            referencedRelation: "calendars"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "calendar_subscriptions_subscriber_id_fkey"
            columns: ["subscriber_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          }
        ]
      }
      events: {
        Row: {
          id: string
          calendar_id: string
          user_id: string
          title: string
          description: string | null
          location: string | null
          start_time: string
          end_time: string
          is_all_day: boolean
          timezone: string
          status: Database["public"]["Enums"]["event_status"]
          is_recurring: boolean
          recurrence_rule: string | null
          max_attendees: number | null
          tags: string[]
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          calendar_id: string
          user_id: string
          title: string
          description?: string | null
          location?: string | null
          start_time: string
          end_time: string
          is_all_day?: boolean
          timezone?: string
          status?: Database["public"]["Enums"]["event_status"]
          is_recurring?: boolean
          recurrence_rule?: string | null
          max_attendees?: number | null
          tags?: string[]
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          calendar_id?: string
          user_id?: string
          title?: string
          description?: string | null
          location?: string | null
          start_time?: string
          end_time?: string
          is_all_day?: boolean
          timezone?: string
          status?: Database["public"]["Enums"]["event_status"]
          is_recurring?: boolean
          recurrence_rule?: string | null
          max_attendees?: number | null
          tags?: string[]
          created_at?: string
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "events_calendar_id_fkey"
            columns: ["calendar_id"]
            isOneToOne: false
            referencedRelation: "calendars"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "events_user_id_fkey"
            columns: ["user_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          }
        ]
      }
      profiles: {
        Row: {
          id: string
          username: string | null
          full_name: string | null
          avatar_url: string | null
          website: string | null
          bio: string | null
          created_at: string
          updated_at: string
        }
        Insert: {
          id: string
          username?: string | null
          full_name?: string | null
          avatar_url?: string | null
          website?: string | null
          bio?: string | null
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          username?: string | null
          full_name?: string | null
          avatar_url?: string | null
          website?: string | null
          bio?: string | null
          created_at?: string
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "profiles_id_fkey"
            columns: ["id"]
            isOneToOne: true
            referencedRelation: "users"
            referencedColumns: ["id"]
          }
        ]
      }
      rsvps: {
        Row: {
          id: string
          event_id: string
          user_id: string | null
          status: Database["public"]["Enums"]["rsvp_status"]
          guest_name: string | null
          guest_email: string | null
          message: string | null
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          event_id: string
          user_id?: string | null
          status?: Database["public"]["Enums"]["rsvp_status"]
          guest_name?: string | null
          guest_email?: string | null
          message?: string | null
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          event_id?: string
          user_id?: string | null
          status?: Database["public"]["Enums"]["rsvp_status"]
          guest_name?: string | null
          guest_email?: string | null
          message?: string | null
          created_at?: string
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "rsvps_event_id_fkey"
            columns: ["event_id"]
            isOneToOne: false
            referencedRelation: "events"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "rsvps_user_id_fkey"
            columns: ["user_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          }
        ]
      }
    }
    Views: {
      [_ in never]: never
    }
    Functions: {
      [_ in never]: never
    }
    Enums: {
      event_status: "draft" | "published" | "cancelled"
      rsvp_status: "pending" | "accepted" | "declined" | "tentative"
    }
    CompositeTypes: {
      [_ in never]: never
    }
  }
}
