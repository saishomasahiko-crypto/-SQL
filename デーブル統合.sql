
-- クロノグラフのバックアップを取る
 COPY shouhin_t
		 TO '/tmp/c.dmp'  USING DELIMITERS '|'

	
-- クロノグラフのバックアップを統合したテーブルにコピーする

 COPY test_shouhin_t
		 FROM  '/tmp/c.dmp'  USING DELIMITERS '|'

-------------------------------------------------------------

-- G-SHOCKのバックアップを取る
 COPY g_shouhin_t
		 TO '/tmp/g.dmp'  USING DELIMITERS '|'

	
-- G-SHOCKのバックアップを統合したテーブルにコピーする

 COPY test_shouhin_t
		 FROM  '/tmp/g.dmp'  USING DELIMITERS '|'

-------------------------------------------------------------

-- ladiesのバックアップを取る
 COPY l_shouhin_t
		 TO '/tmp/l.dmp'  USING DELIMITERS '|'

	
-- ladiesのバックアップを統合したテーブルにコピーする

 COPY test_shouhin_t
		 FROM  '/tmp/l.dmp'  USING DELIMITERS '|'

-------------------------------------------------------------

-- mansのバックアップを取る
 COPY m_shouhin_t
		 TO '/tmp/m.dmp'  USING DELIMITERS '|'

	
-- mansのバックアップを統合したテーブルにコピーする

 COPY test_shouhin_t
		 FROM  '/tmp/m.dmp'  USING DELIMITERS '|'

-------------------------------------------------------------