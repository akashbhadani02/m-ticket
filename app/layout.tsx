import "./globals.css";
import type { Metadata } from "next";
export const metadata: Metadata = { title: "Ek Safar | Movie Tickets", description: "Book your Ek Safar movie tickets online" };
export default function RootLayout({children}:{children:React.ReactNode}) { return <html lang="gu"><body>{children}</body></html>; }