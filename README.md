**AWS Website Deployment with Secure CI/CD**

This project demonstrates production-style deployment of a React application to AWS S3 with CloudFront using GitHub Actions CI/CD and OIDC-based authentication.

**Live Application** : https://codetocloud.fun/ || https://du57324vltth.cloudfront.net

**Architecture Overview**

<img width="876" height="202" alt="image" src="https://github.com/user-attachments/assets/da55e1ee-b04a-4c5f-b7a2-25a0c302cf5c" />


**Deployment Flow**

Developer pushes code -> GitHub Actions pipeline triggers automatically -> React application is built -> GitHub assumes AWS IAM Role using OIDC (no access keys) -> build uploaded to a private S3 bucket ->
CloudFront cache is invalidated -> Users access application via CloudFront using custom domain.


**AWS Services Used**

Amazon S3 (Private bucket for static hosting)

Amazon CloudFront (CDN with Origin Access Control)

AWS IAM Role (OIDC trust with GitHub)

Route 53 (Custom domain - if used)

GitHub Actions (CI/CD automation)


**Security Best Practices Implemented**

1.S3 bucket public access fully blocked

2.CloudFront Origin Access Control (OAC) enabled

3.No IAM user access keys used

4.OIDC-based temporary credentials

5.IAM least privilege policy

6.Custom domain secured via CloudFront SSL


**CI/CD Workflow Steps**

Checkout source code

Setup Node.js 20

Install dependencies

Build React application

Authenticate with AWS using OIDC

Sync build files to S3

Set proper cache headers

Invalidate CloudFront distribution



**🔍 Challenges Faced & Solutions Implemented**

1. **Static Asset Caching Issue**

Problem:
Image were not being cached efficiently, causing repeated origin requests and slower load times.

Solution:
Configured CloudFront and S3 with long-term cache headers:
Cache-Control: public, max-age=31536000, immutable

2. **API Responses Being Cached**

Problem:
Requests under /api/* were unintentionally cached by CloudFront, leading to stale API responses.

Solution:
Created a separate CloudFront behavior for:
  ( This ensured dynamic API responses were always fresh )
Path Pattern: /api/*
Applied:
  * Cache Policy: API No Cache
  * Origin Request Policy: All Viewer
  * Viewer Protocol Policy: Redirect HTTP to HTTPS

3. **SPA Route Refresh Causing 403/404 Errors**

Problem:
Refreshing client-side routes (e.g., /dashboard) returned 403/404 errors from S3.
Solution:
Configured CloudFront Custom Error Responses:
  * 403 → /index.html (HTTP 200)
  * 404 → /index.html (HTTP 200)

4. **CORS Errors from S3 Origin**

Problem:
Browser blocked cross-origin requests due to missing CORS configuration on S3.

Solution:
Configured S3 CORS policy to allow required methods and specific origin (CloudFront/custom domain), resolving browser CORS issues securely.





