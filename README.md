# QuickHour - Free Calendar & Event Management App 📅

QuickHour is a **free and open-source calendar/event management application** built on Next.js, designed to replicate AddEvent.com functionality. This project provides everything you need to build a comprehensive calendar platform with event creation, sharing, RSVP collection, and "Add to Calendar" integration.

[![QuickHour](https://github.com/NextJSTemplates/play-nextjs/blob/main/nextjs-play.png)](https://play.nextjstemplates.com)

## Free Calendar Management Platform 🚀

QuickHour is a completely free calendar and event management solution, perfect for individuals, organizations, and businesses who want professional calendar functionality without subscription costs. It offers essential calendar features, authentication, database integration, and powerful event management capabilities.

### [🚀 View Live Demo](https://play.nextjstemplates.com/)

### [🔌 Documentation](https://nextjstemplates.com/docs)

### Core Features & Integrations ⚡

QuickHour includes all the essential integrations needed to build a fully functional calendar platform:

- **Supabase for Database & Auth**: PostgreSQL database with real-time capabilities and built-in authentication
- **Calendar Event Management**: Create, edit, delete, and organize events with full CRUD operations
- **"Add to Calendar" Integration**: Generate links for Google, Outlook, Apple, and Yahoo calendars
- **Public Event Pages**: Shareable event landing pages with RSVP functionality
- **Multiple Calendar Support**: Users can create and manage multiple calendars
- **Calendar Subscriptions**: Subscribe to public calendars from other users
- **Email Notifications**: Event confirmations and reminders via email
- **ICS File Generation**: Download calendar files for offline use
- **MDX for Content**: Blog system for announcements and calendar-related content

These integrations work together to provide a seamless calendar management experience.

### Essential SaaS Pages & Components and Styled Using Tailwind CSS 🎨

This Next.js SaaS Boilerplate and Starter Kit is **styled using Tailwind CSS**, a highly flexible and customizable utility-first CSS framework. Leveraging the power of Tailwind, each component and page of this kit, including **login, signup, blog, about, and others, has been handcrafted to offer top-notch aesthetics** while maintaining peak usability.

### Crafted Using [🎨 TailGrids Components](https://tailgrids.com)

Play Next.js SaaS boilerplate, you can enjoy a professional-looking website that offers seamless operation, all while significantly reducing your web development time and effort.

---

### 🚀 Deploy Now

[![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new/clone?repository-url=https%3A%2F%2Fgithub.com%2FNextJSTemplates%2Fplay-nextjs)

[![Deploy with Netlify](https://www.netlify.com/img/deploy/button.svg)](https://app.netlify.com/start/deploy?repository=https://github.com/NextJSTemplates/play-nextjs)

### Setup Instructions

Follow these steps to set up and run this template on your local machine:

1. Begin by downloading and extracting the template from **Next.js Templates**.

2. Once you've done that, navigate into the template directory using the **cd** command.

3. Install the necessary dependencies by running the following commands:

```bash
    npm install --legacy-peer-deps
```

**Note:** As of right now React 19 causes peer dependencies issues with some packages, so the `legacy-peer-deps` flag is required.

4. Now you're ready to start the project on your local server. Use the following command to get it up and running:

```bash
    npm run dev
```

This will launch the template on [localhost:3000](http://localhost:3000).

Our comprehensive documentation includes all the guides you'll need for integrating various features.

### Deployment on PaaS

If your project is hosted on a GitHub repository, you can deploy it using free and user-friendly platforms like [Vercel](https://vercel.com/) or [Netlify](https://netlify.com/). Both provide generous free tiers for hosting Next.js projects.

### License Information

Play is Free is completely free and open-source. Feel free to use it for both personal and commercial projects.

### Show Your Support

If you appreciate this project, please consider starring this repository. Your support encourages our team to continue creating more content like this and helps us to reach more users like you!

## Explore More Templates

For a wider range of options, feel free to browse our collection of [Next.js Templates, Boilerplates and Starter Kits](https://nextjstemplates.com/templates).

### Update Log

**06 August 2025** - v2.2.1

- fix: [#21](https://github.com/NextJSTemplates/play-nextjs/issues/21) - Moved context providers to `/src/app/providers.tsx`
- Removed initial loader

**10 April 2025**

- Fix peer deps issue
- Update Next.js for security patch

**29 Jan 2025**

- Upgraded to Next.js 15
- Using `Link` instead of `a` tag
- Fixed all minor bugs

**21 March 2024**

- Upgraded to Next.js 14
- Updated stripe integration
- Fixed auth issues
- Updated all the packages
- Update ts config & fix all the issues
- Update signin & signup page Design
- Integrated Magic link signin
- & Forgot password
