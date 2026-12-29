Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798568134;
	b=YtyI4HFtxtJB+vAT95xM/intKiF28AQCy3jLxwbcM13L0R+ngkSripfhxZRI2tCMterf
	 cMsO9aLvfRimBAegbRHjAc+fDfYUaS8KrxPdC4tvXR+V+heBAKPQBAXo+ZWEL4R92lH5X
	 pfef34MWjoxDxRk3/aEGMoxfZOi0qEzkgwb7sv5Dpb+xFbNF+qk64dcksr9MSWcuozoGw
	 qNFrf29SrLhuoW1ORSWYT+gl3lCHXQxuAx9Cclzf6uofQAsd5M8aWoBaFa2HZU44IOlZf
	 qC6upoJeWtx5dWmep5mu87LVYBld3lOD92xT71RtBHJ1hwEtb8I7ouBe0TUZT3ubpDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Fcc:To:Cc;
	bh=LbihXy5wIY0mLEqav+ljn1IZwYDlse3lEf2gpJohDoQ=;
	b=aCpgm8JqA//IaDT89StbDvoBJ1+PUV5EXQIDDdzS0oD7Nq+JbK+c7fQGwZA3X+JtGtbF
	 GmuzXxdJuIdpQw8+cajehkJeUcDsPGxO/p6RDrBdcW/iBeFPlHLDry7jOpqEyK8PLoIo6
	 2fQMHyuDJuvwFr8n5BHilhQoBzzf0TYSdMAjctS4dzA2DfDfqU+/4lf6gF9lYjGJo33+Y
	 B8Pg7+2+Y6DJW4upnl06FTMdSUAripV+iIcagbqhDU7PRbRdU7vXeVOG4CWBKnapn9Yq9
	 W33ZTQDGjdBNYQccBOkvQdW+nLzngE9pxgVojhHO+lYdgUU/eylq0r4bBLOFvxwJkCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yc0+lxX5;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12309606A687
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 18:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12309606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yc0+lxX5
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-732d3364b75so3690068eaf.3
        for <git@vger.kernel.org>; Tue, 29 Dec 2026 10:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798568133; x=1799172933; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LbihXy5wIY0mLEqav+ljn1IZwYDlse3lEf2gpJohDoQ=;
        b=yc0+lxX5vOa+oHAKGl5bP7pVrJhW9+RkOrXRhcXet1PdN+dp5V6H1gpaXR1aRUbhrR
         oj3ZuLlyluJ0j8B1DkYcTHC4ZaJVs3C9znlqQNiQvG3btRFcXNS80UIw8QYcFzDFUu4k
         lIGVqA5Hlh+yBlFDl+EAzVeTXSnpGbxPmiJN5hmtsgbnn8aa9bSoPocQOOOdKuPhSY1o
         WPziueWU6EsLb47Na+qB07f3NBNlZc4XM1KqQ//Z5KQG7rmSeW3tnXrFdaxxSCOatOq7
         4K93UF7eQWnbJnjWuEMjAmAeIoHuatOlrQhcsty7rNdTLbrE44ktf967feVXJSv+7teg
         5/eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798568133; x=1799172933;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LbihXy5wIY0mLEqav+ljn1IZwYDlse3lEf2gpJohDoQ=;
        b=Xp+DqoLt9sqImsr/JH8ny4ii57nlap8QLS2+vaeyRVtgfrZItD61M9SPvmyYQvS5eV
         p/XvTg6L2bZz+xlvwxtP0FgC/h1gEcHTF/4IstqssocV3iPsglSM0LBAmUKOpJMIXlAp
         OlyB4YspWrl0O01iUnEvTK3+pbGVzTPY98J6nisUQTv7UJwj9DGn4FhJCbAr/D/Ngnsx
         adiGYFh3PhWVYnX/q4Q5eWr+kfqKhwX/8ueh/JLfg8FG3WIOotnJx1/YFqYQOErPnAek
         HUAOnDH2nh8PIiy+3GDKZFNg8YqheA9NR4oEA9117f7Y93TCTC9pKHFOv0H5xIuM2PRp
         QNdQ==
X-Gm-Message-State: AB4q+uEazNEuasAKIbLiTjtnWCjBj445S3Y8KBg9a2vALUYGL8GkBCTf
	GNH5YR7QJN124Q8vfE3Aj6nBxk1z7NOjAPVOewiArh50Wa41kS1BWAYr2H5/tirP
X-Gm-Gg: AZFdTZdGSPimi7XpSIQUXk9QrwrwF4a190veOqrDTyB5zeHEEFmcMMY/eyUiw7AgQWX
	lpCEQabisGoQffRhrODbdvu3YlSahnfSrDuMeLQc3RKr5RV8QLSmzFMQGFrBaKKfOWhMBp9bbIi
	SCmWNmrcsevGwoZN3tgoT2NcuazinP2prh77X3iQ0X757W1qidhZDJ+DnpiYe4jbSNQsSVC5egG
	rKoqiNaWclNcG7C78aeOm3d6+fQkNy825BGJdQDOBvmRqYwDv6dE4xjXdo2KPH/pxciFY995iTE
	P52bX9h1pI+f0Gi+WJQGpA+KG5t/9s3YBMEGdiXTjdano6Dx8YjFODiGRgJv63qDhDN6Ws6Ljdo
	h9+yl+7TJKVZS7/FCdh99n+zOwBTy9y2PFthh7MObPpfASkP3uY5JBEFOIBE0TBWcJ6P6Jb6/P9
	EYOWG603fUQqgT+dhZl8LUE67vMYc6wUihUMvZxXtjyygU9xymUjxv62r1FYCfhJZ1opbgKg4Qj
	p6XspD12ydaH5pR1fpPPkuxOwHOsuonGB/2WAj3bhF3cdQ26JDucLgdWNrxX+UCT4qUDBo5M0b2
	hhBZfEsr70wdmtoClfOphBKrVbVXokQ+v20L/gvqNXdPshU/JKGG728DhUHRL70yjGDOKpjuqaB
	H
X-Received: by 2002:a4a:e911:0:b0:71b:bfc0:11e3 with SMTP id 006d021491bc7-73ac59f88ccmr17820057eaf.45.1798568132931;
        Tue, 29 Dec 2026 10:15:32 -0800 (PST)
Received: from [127.0.0.1] ([135.233.102.55])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-521d45e3e31sm15515203fac.16.2026.12.29.10.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:15:32 -0800 (PST)
Message-Id: <a571d29a005d140f73893a8b61a13aae083e18ee.1798568124.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2324.v4.git.1798568124.gitgitgadget@gmail.com>
References: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
	<pull.2324.v4.git.1798568124.gitgitgadget@gmail.com>
From: "=?UTF-8?q?Jean-No=C3=ABl=20Avila?= via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 29 Dec 2026 18:15:24 +0000
Subject: [PATCH v4 5/5] doc: fix ellipsis in synopsis style for asciidoc and
 asciidoctor
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Fcc: Sent
To: git@vger.kernel.org
Cc: =?UTF-8?Q?Jean-No=C3=ABl?= Avila <jn.avila@free.fr>,
    =?UTF-8?q?Jean-No=C3=ABl=20Avila?= <jn.avila@free.fr>

From: Jean-Noël Avila <jn.avila@free.fr>

Three dots in the synopsis style can be interpreted as an ellipsis or as
three literal dots. This patch fixes the synopsis style to use the ellipsis
character when appropriate, and keep the dots as litera otherwise both for
asciidoc and asciidoctor.

Signed-off-by: Jean-Noël Avila <jn.avila@free.fr>
---
 Documentation/asciidoc.conf.in             |  6 +++---
 Documentation/asciidoctor-extensions.rb.in | 10 +++++-----
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/Documentation/asciidoc.conf.in b/Documentation/asciidoc.conf.in
index 93c63b284a..a6a0d2818d 100644
--- a/Documentation/asciidoc.conf.in
+++ b/Documentation/asciidoc.conf.in
@@ -82,13 +82,13 @@ endif::backend-xhtml11[]
 ifdef::backend-docbook[]
 ifdef::doctype-manpage[]
 [blockdef-open]
-synopsis-style=template="verseparagraph",filter="sed 's!&#8230;\\(\\]\\|$\\)!<phrase>\\0</phrase>!g;s!\\([\\[ |()]\\|^\\|\\]\\|&gt;\\)\\([-=a-zA-Z0-9:+@,\\/_^\\$.\\\\\\*]\\+\\|&#8230;\\)!\\1<literal>\\2</literal>!g;s!&lt;[-a-zA-Z0-9.]\\+&gt;!<emphasis>\\0</emphasis>!g'"
+synopsis-style=template="verseparagraph",filter="sed 's!&#8230;\\(]\\|$\\)!<phrase>\\0</phrase>!g;s!\\([\\[ |()]\\|^\\|\\]\\|&gt;\\)\\([-=a-zA-Z0-9:+@,\\/_^\\$.\\\\\\*]\\+\\|&#8230;\\)!\\1<literal>\\2</literal>!g;s!&lt;[-a-zA-Z0-9.]\\+&gt;!<emphasis>\\0</emphasis>!g'"
 
 [blockdef-listing]
-synopsis-style=template="verseparagraph",filter="sed 's!&#8230;\\(\\]\\|$\\)!<phrase>\\0</phrase>!g;s!\\([\\[ |()]\\|^\\|\\]\\|&gt;\\)\\([-=a-zA-Z0-9:+@,\\/_^\\$.\\\\\\*]\\+\\|&#8230;\\)!\\1<literal>\\2</literal>!g;s!&lt;[-a-zA-Z0-9.]\\+&gt;!<emphasis>\\0</emphasis>!g'"
+synopsis-style=template="verseparagraph",filter="sed 's!&#8230;\\(]\\|$\\)!<phrase>\\0</phrase>!g;s!\\([\\[ |()]\\|^\\|\\]\\|&gt;\\)\\([-=a-zA-Z0-9:+@,\\/_^\\$.\\\\\\*]\\+\\|&#8230;\\)!\\1<literal>\\2</literal>!g;s!&lt;[-a-zA-Z0-9.]\\+&gt;!<emphasis>\\0</emphasis>!g'"
 
 [paradef-default]
-synopsis-style=template="verseparagraph",filter="sed 's!&#8230;\\(\\]\\|$\\)!<phrase>\\0</phrase>!g;s!\\([\\[ |()]\\|^\\|\\]\\|&gt;\\)\\([-=a-zA-Z0-9:+@,\\/_^\\$.\\\\\\*]\\+\\|&#8230;\\)!\\1<literal>\\2</literal>!g;s!&lt;[-a-zA-Z0-9.]\\+&gt;!<emphasis>\\0</emphasis>!g'"
+synopsis-style=template="verseparagraph",filter="sed 's!&#8230;\\(]\\|$\\)!<phrase>\\0</phrase>!g;s!\\([\\[ |()]\\|^\\|\\]\\|&gt;\\)\\([-=a-zA-Z0-9:+@,\\/_^\\$.\\\\\\*]\\+\\|&#8230;\\)!\\1<literal>\\2</literal>!g;s!&lt;[-a-zA-Z0-9.]\\+&gt;!<emphasis>\\0</emphasis>!g'"
 endif::doctype-manpage[]
 endif::backend-docbook[]
 
diff --git a/Documentation/asciidoctor-extensions.rb.in b/Documentation/asciidoctor-extensions.rb.in
index fe64a62d96..04c1d56c1c 100644
--- a/Documentation/asciidoctor-extensions.rb.in
+++ b/Documentation/asciidoctor-extensions.rb.in
@@ -49,8 +49,8 @@ module Git
 
       def process parent, reader, attrs
         outlines = reader.lines.map do |l|
-          l.gsub(/(\.\.\.?)([^\]$\. ])/, '{empty}`\1`{empty}\2')
-           .gsub(%r{([\[\] |()>]|^)([-a-zA-Z0-9:+=~@,/_^\$\\\*]+)}, '\1{empty}`\2`{empty}')
+          l.gsub(/(\.\.\.?)([\]$ ])/, '{empty}&#8230;{empty}\2')
+           .gsub(%r{([\[\] |()>]|^)([-a-zA-Z0-9:+=~@,/_^\$\\\*\.]+)}, '\1{empty}`\2`{empty}')
            .gsub(/(<[-a-zA-Z0-9.]+>)/, '__\\1__')
            .gsub(']', ']{empty}')
         end
@@ -71,7 +71,7 @@ module Git
           # unhandled math; pass source to alt and required mathphrase element; dblatex will process alt as LaTeX math
           %(<inlineequation><alt><![CDATA[#{equation = node.text}]]></alt><mathphrase><![CDATA[#{equation}]]></mathphrase></inlineequation>)
         elsif type == :monospaced
-          node.text.gsub(/(\.\.\.?)([^\]$\.])/, '<literal>\1</literal>\2')
+          node.text.gsub(/(\.\.\.?)([^\]$\.])/, '<literal>&#8230;</literal>\2')
               .gsub(/^\.\.\.?$/, '<literal>\0</literal>')
               .gsub(%r{([\[\s|()>.]|^|\]|&gt;)(\.?([-a-zA-Z0-9:+=~@/_^\$\\\*%]+\.{0,2})+|,)}, '\1<literal>\2</literal>')
               .gsub(/(&lt;[-a-zA-Z0-9.]+&gt;)/, '<emphasis>\1</emphasis>')
@@ -100,8 +100,8 @@ module Git
 
       def convert_inline_quoted node
         if node.type == :monospaced
-          node.text.gsub(/(\.\.\.?)([^\]$.])/, '<code>\1</code>\2')
-              .gsub(/^\.\.\.?$/, '<code>\0</code>')
+          node.text.gsub(/(\.\.\.?)([^\]$.])/, '<code>&#8230;</code>\2')
+              .gsub(/^\.\.\.?$/, '<code>&#8230;</code>')
               .gsub(%r{([\[\s|()>.]|^|\]|&gt;)(\.?([-a-zA-Z0-9:+=~@,/_^\$\\\*%]+\.{0,2})+)}, '\1<code>\2</code>')
               .gsub(/(&lt;[-a-zA-Z0-9.]+&gt;)/, '<em>\1</em>')
 
-- 
gitgitgadget
