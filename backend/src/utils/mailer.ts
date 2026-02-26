import nodemailer from 'nodemailer';
import { env } from '../config/env';

const transporter = nodemailer.createTransport({
  host: env.SMTP_HOST,
  port: env.SMTP_PORT,
  secure: env.SMTP_PORT === 465,
  auth: {
    user: env.SMTP_USER,
    pass: env.SMTP_PASS,
  },
});

export const sendOtpEmail = async (to: string, otp: string) => {
  const mailOptions = {
    from: `"Saah Auto" <${env.SMTP_USER}>`,
    to,
    subject: 'Votre code de vérification Saah Auto',
    text: `Votre code OTP est: ${otp}. Il est valide pendant 10 minutes.`,
    html: `
      <div style="font-family: sans-serif; max-width: 600px; margin: auto;">
        <h2 style="color: #333;">Vérification de votre compte</h2>
        <p>Merci de vous être inscrit sur Saah Auto !</p>
        <p>Veuillez utiliser le code suivant pour vérifier votre adresse e-mail :</p>
        <div style="background-color: #f4f4f4; padding: 15px; border-radius: 5px; font-size: 24px; font-weight: bold; text-align: center; letter-spacing: 5px; margin: 20px 0;">
          ${otp}
        </div>
        <p>Ce code est valide pendant 10 minutes.</p>
        <p>Si vous n'avez pas demandé ce code, vous pouvez ignorer cet e-mail.</p>
      </div>
    `,
  };

  try {
    await transporter.sendMail(mailOptions);
  } catch (error) {
    console.error('Error sending OTP email', error);
    // Suppress throwing here so the API does not hard crash if credentials are just defaults for now
  }
};
