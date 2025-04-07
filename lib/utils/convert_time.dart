String ConvertsTime(int timestamp){

    // Get the current time
    DateTime now = DateTime.now();

    // Convert the timestamp to DateTime object (timestamp is in seconds, so multiply by 1000 to convert to milliseconds)
    DateTime newsTime = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);

    // Calculate the difference between current time and news timestamp
    Duration difference = now.difference(newsTime);

    // Based on the difference, return the appropriate message
    if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''} ago';
    } else {
      return '${difference.inSeconds} second${difference.inSeconds > 1 ? 's' : ''} ago';
    }
  }



