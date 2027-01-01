import {cookies} from "next/headers";import {createHmac,timingSafeEqual} from "crypto";
const sign=()=>createHmac("sha256",process.env.ADMIN_SESSION_SECRET||"").update("ek-safar-admin").digest("hex");
export function validAdmin(){const c=cookies().get("ek_safar_admin")?.value||"",e=sign();try{return !!process.env.ADMIN_PIN&&!!process.env.ADMIN_SESSION_SECRET&&c.length===e.length&&timingSafeEqual(Buffer.from(c),Buffer.from(e))}catch{return false}}
export function setAdminCookie(){cookies().set("ek_safar_admin",sign(),{httpOnly:true,secure:process.env.NODE_ENV==="production",sameSite:"lax",path:"/",maxAge:28800})}export function clearAdminCookie(){cookies().set("ek_safar_admin","",{httpOnly:true,path:"/",maxAge:0})}
