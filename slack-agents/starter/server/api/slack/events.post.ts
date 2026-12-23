import { receiver } from "~/app";

export default defineEventHandler(async (event) => {
  // In v3 of Nitro, we will be able to use the request object directly
  const request = toWebRequest(event);
  return await receiver.POST(request);
});
