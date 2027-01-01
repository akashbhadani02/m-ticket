import mongoose from "mongoose";
const uri=process.env.MONGODB_URI!;
declare global { var mongooseCache: {conn:typeof mongoose|null;promise:Promise<typeof mongoose>|null}|undefined }
let cache=global.mongooseCache||(global.mongooseCache={conn:null,promise:null});
export async function dbConnect(){if(cache.conn)return cache.conn;if(!cache.promise)cache.promise=mongoose.connect(uri);cache.conn=await cache.promise;return cache.conn;}
