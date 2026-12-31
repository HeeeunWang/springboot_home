package com.mysite.sbb;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

import org.commonmark.node.Node;
import org.commonmark.parser.Parser;
import org.commonmark.renderer.html.HtmlRenderer;
import org.springframework.stereotype.Component;

@Component
public class CommonUtil {    
    // ${CommonUtil.~~} 로 사용
    // jsp에서 사용시 WebConfig.java 필요
    private static final DateTimeFormatter FMT = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");

    public String format(LocalDateTime dateTime){
        return dateTime==null? "":dateTime.format(FMT);
    }

    public String markdown(String markdown){
        Parser parser = Parser.builder().build();
        Node document = parser.parse(markdown);
        HtmlRenderer renderer = HtmlRenderer.builder().build();
        return renderer.render(document);
    }
}
