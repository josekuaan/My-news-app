
class NewsResponse{
  List<News>? news;
  NewsResponse.fromJson(Map<String,dynamic>json){
    print(json);
    news= List<News>.from(
        json["news"].map((x) => News.fromJson(x)));
  }
}
class News {
  News(this.id,this.category,this.source, this.headline,this.summary,this.time,this.url, this.image);

  String? headline;
  String? summary;
  String? category;
  String? source;
  String? url;
  String? image;
  int? time;
  int? id;
  News.fromJson(Map<String,dynamic>json){
    if(json['headline']!=null){
      headline=json['headline'];
    }
    if(json['summary']!=null){
      summary=json['summary'];
    }
    if(json['category']!=null){
      category=json['category'];
    }
    if(json['source']!=null){
      source=json['source'];
    }
    if(json['datetime']!=null){
      time=json['datetime'];
    }
    if(json['url']!=null){
      url=json['url'];
    }
    if(json['image']!=null){
      image=json['image'];
    }

    if(json['id']!=null){
      id=json['id'];
    }
  }
}
