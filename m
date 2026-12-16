Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430673;
	b=vyxL5spN2y0PJzARfkOXLmHzUIYPquAn3d4XMpv0I7v9DX6BwivWHpe6fEIA/g9CweJB
	 9R1/h28ep5293WE2uuBdaSaasYjBeoQmlNzXbjf/3kfCMllY1fTwFVK4qagXttwOJpI0J
	 THNeU6wSxB8ZWGP/l+wIBX06i4Z41nJmbjg/s75IbKt+hI1N7O/oZJUb//hbTQga+sFuZ
	 /rtRzx1rGzGdy8m5tWNEIO6pj8EtLIords+mxN+uWDGJRwwaBNUCx74DNHiObgcJvU7Vu
	 LKrJrx/sISZz80FLLmnO1soTESYwTLMsZ3o7xfwNNTiKQk+wCk68k6gTHc/C7PkYFOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OkOpLiWIL6D/OT4dzC728Wk7NGcIcqe4uyqjMjpCTIw=;
	b=V8MJ/rBl9/J7VbHHlKMzqDBP0EF/VCgHUIP59egOSQyr9jvzZ50uUm87aA7UW40wem3Z
	 4VhRQbw7PyeXpxvDZ9gGqOfamcpnfu3CDiPyqePT8u3OTmZRbwls7pUBvZFdI7KHca2Gn
	 2lo9KKEtEzlMakEta1B5OKINoAXk+HokKsM2uuGjHC/0KCB3ELr0+9RWPtPp5osE2AafE
	 K/f7GPcgn3y0mG8m+Urgr9iCr3OBaFHaVvNc+fLBklmWKfKbTt2N005BU7oC0frgOqLkl
	 /C+GvsGUomYOpRJ/czJUpF8Ed9oPb8dnnmPjClZhOKnZrqhdQNLthHu6Ws5lhzVt4/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I+EToNcy;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B8B606A324
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 14:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2B8B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I+EToNcy
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so566425e9.1
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 06:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430671; x=1798035471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OkOpLiWIL6D/OT4dzC728Wk7NGcIcqe4uyqjMjpCTIw=;
        b=I+EToNcym4j13MCc9HBbF1wYuR9vYCYV2mW2BYOPnYMLLmZA6z2gDE8zmDIJZSh9rX
         cBR+Z9HirvCw0t8AqVhcrhqGmQL1rkBIHmHQTIttRWLP2R+VxpxE0EWO0ovbPLQdNeDP
         IkSpdTfhXn8DQpTemLGyDJWnEBOISDtzRH1oBglhqnIAbB1HEn2noEaVrdmF+h0Jrmwh
         MaXNLLIGE1+0kYKhILvja5rCGiWFuIVWmQhJNKfjKP5zEWQOSYIEM2cB8u28H83P6KrI
         7S4qq6jD80BPHxuD2PJg6BePHM6KCgw966uSbFUz5TQy6k0dZrKymAkwibx2xYE5RFjU
         53mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430671; x=1798035471;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OkOpLiWIL6D/OT4dzC728Wk7NGcIcqe4uyqjMjpCTIw=;
        b=gdS+nA7dbWUxKYV3wyWwk/BdTTnxcOajr8IaQ13KVONQ7kpNVB4Z2XaaA8lYpYkFDN
         DWJImZFdnqE0fD9DLDBiT26S2UP+cNlJojanWBQuv9U46LPKBJurerxdQ54avbPkYgj7
         ip+5X4NnOG6Or6wtg6VXEnQXjhqDd3D0P6HHEddzElun871EYWjQF841gzBfCWO3TNfV
         chicFSEsZW/gvNW7muajkw3SPci57m7aV392VEqLp3bkc+cOOAsFhfVscsU0GLTM/4dh
         DMWwMSrnaq80OqHcRl9ti4qiegzzth4tmW89y9+elp1UkXszjCj21NVoYNZiFtGmz221
         5zoQ==
X-Gm-Message-State: AB4q+uHancO0pkAC6IEzTuNCqByg/5NALzHi1pxiAowRggBrH/AvhaJo
	jZYLbi1Xwtxn3qtO90IruFixHSPjLz+fR7Z4dANC8amQfrvU+iZ9EWflzpM/apJREp8=
X-Gm-Gg: AZFdTZfLqXBVOmceEE+jlBWNqfQz+XfIp4CWnkXRgutyDpwalzB+2nwCzJ3OCslAfDs
	dDemcipEeceeJSWJNwgt58dh9negcVefkv35hp+L1BDTgKUywCZjR6qhENOOKd1UjQLKJPvQoSP
	WkVWydqLbuYMgsBFhVq9mtYEUjtKrrzx5jausANJA3uicWi5C0f8qfWPvuXIL0HgC48N8fHCCdc
	4HabU9EV6r6SFa7K/wTSl8Z7BXyOzGD3LdindPxpZhn1OXJgsHJK7EJptUtz06aIhYUw6BDZGKu
	jufE0ndXtZcg8f6yPPhW+jd87dM/r75qY8MKnbx/Su6irhArCTU+fmxZTi7oanpLWpRcO62q0ur
	huBjpxgvfQzryEpKqlZ15F6lVBGdO2UVjmQ62ypis5n0Y5FnR6jwDOmXnP6O7KoKxW9VygOkbiZ
	UNvaZm++FupG4FvlX91IweQwD1c+RyfuaX6i3CAq83QoqJM0jhTpDfXbKmR+1zlQ345xMnCvAnY
	qk+n3VmX0ERYLfZ9rtczUZm1+KxB1YJrh/8/bs93yndqOunM2sYelwAmRgQkvjmLdE9veDodWnr
	NHL9dQHfHB08uQ/0csa2//5IJlyKtHTpJbPjgiPn5b6pctcjocqEBMRpVWeM8SG93iXVpfV0/Wo
	=
X-Received: by 2002:a05:600c:4e44:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bd98fc15f6mr3006225e9.11.1797430671036;
        Wed, 16 Dec 2026 06:17:51 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm5578700f8f.42.2026.12.16.06.17.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:17:50 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>,
	Jeff King <peff@peff.net>,
	Karthik Nayak <karthik.188@gmail.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>
Subject: [PATCH v3 1/2] fetch: test that --force clobbers a changed tag
Date: Wed, 16 Dec 2026 14:17:47 +0000
Message-ID: <6ee374acd4ddf66ceadf3bf34ddbf45d4cc3feb5.1797430656.git.orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797430656.git.orgads@gmail.com>
References: <20261121214633.1523706-1-orgads@gmail.com> <cover.1797430656.git.orgads@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Changed tags can be force-fetched with a "+" refspec or with --force,
but only the refspec was tested. The test also didn't check that the
tag was actually updated, only that fetch succeeded.

Add the --force case, and check the tag after each forced fetch.

Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
 t/t5516-fetch-push.sh | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/t/t5516-fetch-push.sh b/t/t5516-fetch-push.sh
index 2f46ddc9ba..68e0e2de27 100755
--- a/t/t5516-fetch-push.sh
+++ b/t/t5516-fetch-push.sh
@@ -1160,6 +1160,12 @@ test_force_push_tag () {
 test_force_push_tag "lightweight tag" "-f"
 test_force_push_tag "annotated tag" "-f -a -m'tag message'"
 
+check_child1_tag () {
+	git rev-parse testTag >expect &&
+	git -C ../child1 rev-parse testTag >actual &&
+	test_cmp expect actual
+}
+
 test_force_fetch_tag () {
 	tag_type_description=$1
 	tag_args=$2
@@ -1177,7 +1183,12 @@ test_force_fetch_tag () {
 			git commit -m 'file1' &&
 			git tag $tag_args testTag &&
 			test_must_fail git -C ../child1 fetch origin tag testTag &&
-			git -C ../child1 fetch origin '+refs/tags/*:refs/tags/*'
+			git -C ../child1 fetch origin '+refs/tags/*:refs/tags/*' &&
+			check_child1_tag &&
+			git tag $tag_args testTag HEAD^ &&
+			test_must_fail git -C ../child1 fetch origin tag testTag &&
+			git -C ../child1 fetch --force origin tag testTag &&
+			check_child1_tag
 		)
 	"
 }
-- 
2.53.0

