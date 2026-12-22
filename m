Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955835;
	b=RLKk9DsPuwgjNv4OR+l0k+ytqPGSrek0HqR/ssW9eS1qQFjrOALKA/Lb/aeDtoA/HrrN
	 Yy1MUgL9WCNG//bbFbo2JHzQZdGeQI60yUacpvlu5WLxeqBiR26jq47OPjGz4n2TUZKZX
	 6Iw9Md+eoz4E/5hGvngxAlGbUDjsNomPEv555lVe8t0ISijY+RwLHlnPF3KmMH3I0S5Y+
	 uSWt2RytTqohp/li5iqruXRbzGPbqEkymX+zTL3kXa2+HJdGyE8Xdn20AAyAI1EghbjyR
	 Bs5Xve0Pm8y1hG/1x9YIrncoRXKb8dUXu7paDichqSJURrXYkimw7lL4qwSM8RdNXwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955835;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=4hSdJ/pTKGt7kWR+GlvjSZrUr4OxtUyEyXO/BmZxvcA=;
	b=5rIATLWtqpVpp6vrWM81lAaE6tchp7Mm1MfTDp9r952U15dr1skVtRwDw+KGqQH6mvaR
	 ITGrrNAj0Xm0lCYJL9cE5A5eiwggmHjfqbIOq+e2I9s7z8bpcIHPXm0LA/iXUBaX2dEI2
	 86O8tYzE5+ZfdHoHP5at6cS6caJozpdHXHRZuLyCJh+0tX/cKq6DZ9MBGwI20SehKHsX5
	 LDe/N4HXgGUN2IK+iNIEEGa2U9P78b4GtJjMTouCs8laapoc+x7iIK7n/Yp/Ym7mH7Udx
	 Iq++ZphpwP6wME1ysYLlTUexbn0JyG3YAr8alce0+u+Bh92OTC9kRfYBv21q0FT5EDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=cR9mVeSl;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BAC606A333
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 16:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28BAC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=cR9mVeSl
DKIM2-Signature:  i=1; m=1; t=1797955831;
 mf=PEpvaGFubmVzLlNjaGluZGVsaW5AZ214LmRlPg==;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:iag2DIl63FGHp44JjhS0LPZRGiA5
   Gtxj7AkBO1390BxoIbbENi4YPR7VhBf/as+J07C1x85qWll2GqKOw5/DhP0mp/YxaYgEU5auwKx
   LcUhrG0MlyuCteAXw+0oc3oB8uveYzbuVV/gZYtbFGHrO8JHSufZ+spTVqAXxRF/vniTTiFKiZJ
   ysCqSqWA+XfURD1gNldeOVgYaUENYJp9ARbU/HQpL+zBYsz4Dm228is0kdFBE6rVJZ7L50sZzh5
   +aJ7rFYztvlGbKML6RaFLlwWZAG1hhbhmfGGlLv2Y5NR+3uiEZpJXM7syksKIJ+UA3HHDayaz48
   edViYq7OUKQZBA==;
Message-Instance:  m=1;
 h=sha256:
   stryyNiOSD6uJcypVn91zDjTWz9dYdke5Y/Lt/apa5I=:
   4hSdJ/pTKGt7kWR+GlvjSZrUr4OxtUyEyXO/BmZxvcA=,
  sha512:
   5Jg8pXt9rbd6V94e2AKIyo5mGx6RdzQQ+naCqVrfX41I+05o9TyDzHXeTDXOP8sPK9zsOBVN2R+Igk0VNevEXQ==:
   rEpLYSm0Wn0TsD7DhA9SXt32+A5cqyxjCTh+tDAk+jLDdXqQtGyatQN16uCIJRJBFo1em3BXKNEYETsx+lgHnQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797955831; x=1798560631;
	i=johannes.schindelin@gmx.de;
	bh=4hSdJ/pTKGt7kWR+GlvjSZrUr4OxtUyEyXO/BmZxvcA=;
	h=X-UI-Sender-Class:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=cR9mVeSlTAB+xP6pYFXD3G4z5gwUAzkqaZ/SQBKVZ8bS3PEsNiVpoY8zxkLf1paA
	 W3ibshOFjB3gs0AJN772vF3tF+9clQ/hBZyWtj9C9CyCheI94/7k6Pl6m0fruOKWh
	 rP0HgpeSy4ScaiJXLc8So0yaHUxBUQvKUPlqrekY68Ei5BbyEYaNWwGK9vD2zkgsz
	 fqI3xux9OAUbZ/bHqCIa41D1n9WqeAVtRK4zngcZCVky+t1MuNOeSALXyeYTh7AHd
	 Ql1NIQ2uNRisBWlIA7ZGdZlikaRwLQAuflUvaDHjLFI1t50HCIXGklAA58rvjFZD5
	 PlPNdIPxyKQ4blv1KQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MbAci-1yCuI32xRY-00mKHU; Tue, 22
 Dec 2026 17:10:31 +0100
Date: Tue, 22 Dec 2026 17:10:29 +0100 (CET)
From: Johannes Schindelin <Johannes.Schindelin@gmx.de>
To: git@vger.kernel.org
cc: git-packagers@googlegroups.com
Subject: Where's Git for Windows v2.98.0?
Message-ID: <c640b5c2-11a8-5e56-d8eb-e1eb4b46213c@gmx.de>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Provags-ID: V03:K1:fqc9fKTGeCDdoqo3E1OwivpU4U+8Z3h+CmJILq40F87Ta/+X+aS
 xVP00tQetey60ZzWpTCOvbSGjVkC4WD8+d4gqv/JjqWogH/nZl55LmmTCNthyIsQqGmC3eH
 nOSWCOBitX35km/ArnLvLo0h4+KPoJxXFBqH9S1ffIeegPZsKQgdHioch5E8A845iQ3Yf16
 ecUkJ47ehnVUPfY9ghlEQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:t6pzzDA60A8=;0pITdDGraybgnaIw4wWeFuJqhS+
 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
 tjh6ojfgQ==

Hi team,

Git for Windows v2.98.0 has a large delta vs the previous release. I need
time to validate the final release candidate adequately with all these
changes prior to releasing. Hence I am delaying the release until next
year to avoid a scramble when most Git for Windows maintainers (including
myself) are on holiday break.

Happy Holidays!
Johannes
