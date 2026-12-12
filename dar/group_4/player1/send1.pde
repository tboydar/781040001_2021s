
// Upload stays disabled unless the operator supplies a trusted test endpoint.
final String uploadEndpoint = "";

void sendToCloud() {
  if (!uploadEndpoint.startsWith("https://")) return;
  PostRequest post = new PostRequest(uploadEndpoint);

  post.addHeader("Content-Type", "application/x-www-form-urlencoded");

  String send ="";
  for (int i = 0; i<data.size(); i++) {
    println(data.get(i));
    send+= data.get(i)+"\n";
  }

  post.addData("dataIn", send ); //add data to request


  post.send(); //send request
  println("send to post");
  println(    );
  mode = 0;
}
