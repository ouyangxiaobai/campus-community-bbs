package campusbbs.model.bean;

import campusbbs.model.vo.Club;

//编辑协会实体类
public class ClubEditBean {
	
	private Club club;
	private String url;

	public ClubEditBean() {
		super();
		// TODO Auto-generated constructor stub
	}

	public Club getClub() {
		return club;
	}

	public void setClub(Club club) {
		this.club = club;
	}

	public String getUrl() {
		return url;
	}

	public void setUrl(String url) {
		this.url = url;
	}
			
}
