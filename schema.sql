CREATE TABLE `bbs_user` (
  `userName` varchar(32) NOT NULL DEFAULT '',
  `passwd` varchar(64) NOT NULL DEFAULT '',
  PRIMARY KEY (`userName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `club` (
  `clubName` varchar(32) NOT NULL,
  `clubIcon` varchar(64) NOT NULL DEFAULT '',
  `clubDescribe` varchar(2048) NOT NULL DEFAULT '',
  `clubTypeId` int(11) DEFAULT '0',
  PRIMARY KEY (`clubName`),
  KEY `clubtype` (`clubTypeId`),
  CONSTRAINT `clubtype` FOREIGN KEY (`clubTypeId`) REFERENCES `club_type` (`clubTypeId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `club_admin` (
  `userName` varchar(32) NOT NULL,
  `clubName` varchar(32) NOT NULL,
  PRIMARY KEY (`userName`,`clubName`),
  KEY `clubName` (`clubName`),
  CONSTRAINT `club_admin_ibfk_1` FOREIGN KEY (`userName`) REFERENCES `bbs_user` (`userName`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `club_admin_ibfk_2` FOREIGN KEY (`clubName`) REFERENCES `club` (`clubName`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `club_type` (
  `clubTypeId` int(11) NOT NULL AUTO_INCREMENT,
  `clubType` varchar(64) NOT NULL DEFAULT '',
  PRIMARY KEY (`clubTypeId`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

CREATE TABLE `mail_server` (
  `emailServerId` int(11) NOT NULL AUTO_INCREMENT,
  `domain` varchar(32) NOT NULL DEFAULT '',
  PRIMARY KEY (`emailServerId`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8;

CREATE TABLE `post` (
  `postId` int(11) NOT NULL AUTO_INCREMENT,
  `postTitle` varchar(80) NOT NULL DEFAULT '',
  `postContent` varchar(2048) DEFAULT NULL,
  `postTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `lastTime` timestamp NOT NULL DEFAULT '2020-11-14 14:41:43',
  `userName` varchar(32) NOT NULL,
  `clubName` varchar(32) NOT NULL,
  `postTypeId` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`postId`),
  KEY `userName` (`userName`),
  KEY `clubName` (`clubName`),
  KEY `posttype` (`postTypeId`),
  CONSTRAINT `post_ibfk_1` FOREIGN KEY (`userName`) REFERENCES `bbs_user` (`userName`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `post_ibfk_2` FOREIGN KEY (`clubName`) REFERENCES `club` (`clubName`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `posttype` FOREIGN KEY (`postTypeId`) REFERENCES `post_type` (`postTypeId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=450 DEFAULT CHARSET=utf8;

CREATE TABLE `post_type` (
  `postTypeId` int(11) NOT NULL AUTO_INCREMENT,
  `postType` varchar(64) NOT NULL DEFAULT '',
  `color` varchar(16) DEFAULT NULL,
  PRIMARY KEY (`postTypeId`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8;

CREATE TABLE `reply` (
  `replyId` int(11) NOT NULL AUTO_INCREMENT,
  `replyContent` varchar(512) NOT NULL,
  `replyTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `postId` int(11) NOT NULL,
  `userName` varchar(32) NOT NULL,
  PRIMARY KEY (`replyId`),
  KEY `postId` (`postId`),
  KEY `userName` (`userName`),
  CONSTRAINT `reply_ibfk_1` FOREIGN KEY (`postId`) REFERENCES `post` (`postId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `reply_ibfk_2` FOREIGN KEY (`userName`) REFERENCES `bbs_user` (`userName`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=314 DEFAULT CHARSET=utf8;

CREATE TABLE `system_admin` (
  `adminName` varchar(16) NOT NULL DEFAULT '',
  `passwd` varchar(64) NOT NULL DEFAULT '',
  PRIMARY KEY (`adminName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `user_info` (
  `userName` varchar(32) NOT NULL DEFAULT '',
  `nickname` varchar(255) NOT NULL DEFAULT '用户',
  `head` varchar(64) NOT NULL DEFAULT '',
  `emailAccount` varchar(64) NOT NULL DEFAULT '',
  `emailServerId` int(11) NOT NULL DEFAULT '1',
  PRIMARY KEY (`userName`),
  KEY `mail_domain` (`emailServerId`),
  CONSTRAINT `mail_domain` FOREIGN KEY (`emailServerId`) REFERENCES `mail_server` (`emailServerId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `user_info_ibfk_1` FOREIGN KEY (`userName`) REFERENCES `bbs_user` (`userName`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;