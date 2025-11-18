import './globals.css';

export const metadata = {
title: "allcompoapp",
description: "Generated with Backstage Next.js template"
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
return (
<html lang="en">
<body>{children}</body>
</html>
);
}