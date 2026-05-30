import React from "react";
import Link from "next/link";

export default function Home() {
  return (
    <div className="w-full">
      {/* Hero Section */}
      <section className="min-h-screen bg-gradient-to-br from-primary-50 to-primary-100 dark:from-slate-900 dark:to-slate-800 flex items-center">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-20">
          <div className="text-center">
            <h1 className="text-5xl md:text-6xl font-bold text-slate-900 dark:text-white mb-6">
              Master Biotechnology Exams
            </h1>
            <p className="text-xl text-slate-600 dark:text-slate-300 mb-8 max-w-3xl mx-auto">
              Comprehensive online platform with AI-powered learning, real-time progress tracking,
              and expert preparation for GAT-B, GATE, JAM, NET, and PhD entrance exams.
            </p>
            <div className="flex flex-col sm:flex-row gap-4 justify-center">
              <Link
                href="/signup"
                className="px-8 py-3 bg-primary-600 text-white font-semibold rounded-lg hover:bg-primary-700 transition-colors"
              >
                Get Started Free
              </Link>
              <Link
                href="/exams"
                className="px-8 py-3 bg-white dark:bg-slate-800 text-primary-600 dark:text-primary-400 font-semibold rounded-lg border-2 border-primary-600 dark:border-primary-400 hover:bg-slate-50 dark:hover:bg-slate-700 transition-colors"
              >
                Explore Courses
              </Link>
            </div>
          </div>
        </div>
      </section>

      {/* Features Section */}
      <section className="py-20 bg-white dark:bg-slate-900">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div className="text-center mb-16">
            <h2 className="text-4xl font-bold text-slate-900 dark:text-white mb-4">
              Powerful Features
            </h2>
            <p className="text-xl text-slate-600 dark:text-slate-300">
              Everything you need to ace your entrance exams
            </p>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
            {[
              {
                icon: "📚",
                title: "Comprehensive Curriculum",
                description: "Complete study materials for all exams with detailed notes, flowcharts, and diagrams",
              },
              {
                icon: "🎯",
                title: "Practice Tests",
                description: "Real exam-like quizzes and mock tests with detailed answer explanations",
              },
              {
                icon: "🤖",
                title: "AI-Powered Learning",
                description: "Personalized learning paths and AI doubt solver for better understanding",
              },
              {
                icon: "📊",
                title: "Progress Tracking",
                description: "Real-time analytics showing your strengths and areas for improvement",
              },
              {
                icon: "🌍",
                title: "Multi-Language",
                description: "Learn in your preferred language - 8+ languages supported",
              },
              {
                icon: "🏆",
                title: "Competitive Analysis",
                description: "Compare your performance with other learners and see rankings",
              },
            ].map((feature, index) => (
              <div
                key={index}
                className="p-6 bg-slate-50 dark:bg-slate-800 rounded-lg hover:shadow-lg transition-shadow"
              >
                <div className="text-4xl mb-4">{feature.icon}</div>
                <h3 className="text-xl font-semibold text-slate-900 dark:text-white mb-2">
                  {feature.title}
                </h3>
                <p className="text-slate-600 dark:text-slate-400">{feature.description}</p>
              </div>
            ))}
          </div>
        </div>
      </section>

      {/* Exams Section */}
      <section className="py-20 bg-slate-50 dark:bg-slate-800">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div className="text-center mb-16">
            <h2 className="text-4xl font-bold text-slate-900 dark:text-white mb-4">
              Prepare for Top Exams
            </h2>
            <p className="text-xl text-slate-600 dark:text-slate-300">
              Master the exams that matter most
            </p>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-5 gap-6">
            {["GAT-B", "GATE", "JAM", "NET", "PhD Entrance"].map((exam) => (
              <div
                key={exam}
                className="bg-white dark:bg-slate-900 p-6 rounded-lg text-center hover:shadow-lg transition-shadow"
              >
                <h3 className="text-lg font-semibold text-slate-900 dark:text-white mb-2">
                  {exam}
                </h3>
                <p className="text-sm text-slate-600 dark:text-slate-400 mb-4">
                  Complete preparation
                </p>
                <Link
                  href={`/exams/${exam.toLowerCase()}`}
                  className="text-primary-600 dark:text-primary-400 font-semibold hover:underline"
                >
                  Learn More →
                </Link>
              </div>
            ))}
          </div>
        </div>
      </section>

      {/* CTA Section */}
      <section className="py-20 bg-gradient-to-r from-primary-600 to-primary-700 text-white">
        <div className="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
          <h2 className="text-4xl font-bold mb-6">Ready to Transform Your Learning?</h2>
          <p className="text-xl mb-8 opacity-90">
            Join thousands of students already achieving their goals with BioSciences Mastery
          </p>
          <div className="flex flex-col sm:flex-row gap-4 justify-center">
            <Link
              href="/signup"
              className="px-8 py-3 bg-white text-primary-600 font-semibold rounded-lg hover:bg-slate-100 transition-colors"
            >
              Start Free Trial
            </Link>
            <Link
              href="/pricing"
              className="px-8 py-3 border-2 border-white text-white font-semibold rounded-lg hover:bg-white/10 transition-colors"
            >
              View Pricing
            </Link>
          </div>
        </div>
      </section>
    </div>
  );
}
