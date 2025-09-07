import { Metadata } from 'next'

export const metadata: Metadata = {
  title: 'Calendars | QuickHour',
  description: 'Manage your calendars and events with QuickHour - the free calendar management tool.',
}

export default function CalendarsPage() {
  return (
    <section className="pt-20 pb-12 lg:pt-[120px] lg:pb-[90px]">
      <div className="container">
        <div className="text-center mb-12">
          <h1 className="text-4xl font-bold text-dark dark:text-white mb-4">
            My Calendars
          </h1>
          <p className="text-lg text-body-color dark:text-dark-6 max-w-2xl mx-auto">
            Create and manage multiple calendars for your events. Share calendars with others and keep everything organized.
          </p>
        </div>

        <div className="max-w-4xl mx-auto">
          <div className="bg-white dark:bg-dark rounded-lg shadow-lg p-8 text-center">
            <div className="mb-6">
              <div className="w-16 h-16 bg-primary/10 rounded-full flex items-center justify-center mx-auto mb-4">
                <svg
                  className="w-8 h-8 text-primary"
                  fill="none"
                  stroke="currentColor"
                  viewBox="0 0 24 24"
                >
                  <path
                    strokeLinecap="round"
                    strokeLinejoin="round"
                    strokeWidth={2}
                    d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"
                  />
                </svg>
              </div>
              <h3 className="text-xl font-semibold text-dark dark:text-white mb-2">
                Calendar Management Coming Soon
              </h3>
              <p className="text-body-color dark:text-dark-6">
                We're setting up the foundation for your calendar management system.
                Soon you'll be able to create, edit, and share calendars with powerful features.
              </p>
            </div>

            <div className="grid grid-cols-1 md:grid-cols-3 gap-6 mt-8">
              <div className="p-4 border border-gray-200 dark:border-dark-3 rounded-lg">
                <h4 className="font-semibold text-dark dark:text-white mb-2">Create Events</h4>
                <p className="text-sm text-body-color dark:text-dark-6">
                  Add events with detailed information, recurring schedules, and attendee management.
                </p>
              </div>
              <div className="p-4 border border-gray-200 dark:border-dark-3 rounded-lg">
                <h4 className="font-semibold text-dark dark:text-white mb-2">Share Calendars</h4>
                <p className="text-sm text-body-color dark:text-dark-6">
                  Make calendars public or share privately with specific users.
                </p>
              </div>
              <div className="p-4 border border-gray-200 dark:border-dark-3 rounded-lg">
                <h4 className="font-semibold text-dark dark:text-white mb-2">Add to Calendar</h4>
                <p className="text-sm text-body-color dark:text-dark-6">
                  Generate links for Google, Outlook, Apple, and Yahoo calendars.
                </p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>
  )
}
