import 'friends.dart';
import 'usercomment.dart';
import 'userpost.dart';
import 'account.dart';

class Userdata {
  List<Userpost> userList = [
    Userpost(
      userImg: 'assets/profiles/jim.jpg',
      userName: 'butchok',
      time: '2 hours ago',
      postContent: 'YG Mah Whaaaat',
      postImg: 'assets/posts/vans.jpg',
      numComments: '1',
      numShare: '100',
      isLiked: false,
    ),
    Userpost(
      userImg: 'assets/profiles/zeta.png',
      userName: 'Zeta',
      time: '3 hours ago',
      postContent: 'Rawr',
      postImg: 'assets/posts/nigaa.jpg',
      numComments: '1',
      numShare: '10k',
      isLiked: false,
    ),
  ];

  List<Friend> friendList = [
    Friend(img: 'assets/profiles/brader.jpg', name: 'brader'),
    Friend(img: 'assets/profiles/bugoy.jpg', name: 'Bugoy na koykoy'),
    Friend(img: 'assets/profiles/jeniza.jpg', name: 'Jeniza'),
    Friend(img: 'assets/profiles/pastor.jpg', name: 'pastor'),
  ];

  List<Usercomment> commentList = [
    Usercomment(
      commenterimg: 'assets/profiles/brader.jpg',
      commenterName: 'brader',
      commentTime: '1 min ago',
      commentContent: 'nice brader!!',
    ),
    Usercomment(
      commenterimg: 'assets/profiles/bugoy.jpg',
      commenterName: 'bugoy na koykoy',
      commentTime: '4 mins ago',
      commentContent: '2joints',
    ),
    Usercomment(
      commenterimg: 'assets/profiles/jeniza.jpg',
      commenterName: 'Jeniza',
      commentTime: '39 mins ago',
      commentContent: 'This bro is tripping',
    ),
    Usercomment(
      commenterimg: 'assets/profiles/pastor.jpg.',
      commenterName: 'Pastor',
      commentTime: '1 hour ago',
      commentContent: 'Nice one Bro',
    ),
  ];

  Account myUserAccount = Account(
    name: 'Jimmy Gwapo',
    username: 'jimmy123',
    email: 'J.redondo.545746@umindanao.edu.ph',
    img: 'assets/profiles/jimmy.jpg',
    numFollowers: '5',
    numPosts: '1',
    numFollowing: '69',
    numFriends: '100',
    password: '1234',
  );

  List<Account> accounts = [];

  Userdata() {
    accounts.add(myUserAccount);
  }

  Account? login(String username, String password) {
    try {
      return accounts.firstWhere(
        (account) =>
            account.username == username && account.password == password,
      );
    } catch (e) {
      return null;
    }
  }

  void registerAccount(Account account) {
    accounts.add(account);
  }
}
