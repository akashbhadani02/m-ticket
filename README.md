# Ek Safar Movie Ticket Booking — MongoDB edition

### Configured
- MongoDB Atlas database using Mongoose
- UPI ID: `aducateenglish@okhdfcbank`
- Ticket rates: ₹149, ₹249, ₹349, ₹499
- Mandatory non-refundable/non-cancellable acknowledgement at checkout
- UTR collection and admin manual approval/rejection
- Server-side admin PIN with signed HTTP-only session cookie

### Seat price layout in this starter
Row A ₹149; rows B-C ₹249; rows D-E ₹349; row F ₹499. Change `price()` in `app/page.tsx` and matching `priceFor()` in `app/api/bookings/route.ts` if your venue seat map should differ.

### Setup
1. Create a MongoDB Atlas cluster and database user.
2. Copy `.env.example` to `.env.local`.
3. Put your MongoDB connection string in `MONGODB_URI`.
4. Set a private `ADMIN_PIN` and a random `ADMIN_SESSION_SECRET` (32+ chars).
5. Run `npm install`, then `npm run dev`.
6. Push to GitHub; import into Vercel; add all 3 environment variables and redeploy.

### Manual payment
The site opens a UPI payment intent for the configured UPI ID and selected amount. Customer enters UTR. Admin must independently check the bank/UPI credit before approving. UTR is not automatic payment verification.

### Important
The mandatory checkbox records the customer's acknowledgement of the non-refundable/non-cancellable policy. A checkbox does not override applicable consumer-protection laws or statutory refund rights. Have the exact policy reviewed before public launch. This starter needs further production hardening including rate limits, CAPTCHA, atomic seat holds/expiry, stronger admin access controls, privacy/retention policy and QR ticket check-in. The booking API checks seat conflicts, but high-volume concurrent bookings need a transactional reservation mechanism.
