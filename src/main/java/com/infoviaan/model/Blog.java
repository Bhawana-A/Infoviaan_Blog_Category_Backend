package com.infoviaan.model;

import java.sql.Timestamp;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;



@Data
@NoArgsConstructor
@AllArgsConstructor
public class Blog {
	
    private int blogId;
    private String title;
    private String summary;
    private String content;
    private String difficultyLevel;    //enum to string
    private int readTime;
    private String thumbnailUrl;
    private int categoryId;
//    private int adminId;
    private Timestamp createdAt;
    private Timestamp updatedAt;

}