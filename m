Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=208.87.133.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194008;
	b=aiJ28MRl35BY79yLnKmH+KgpO0L4Ie0qZZ6gUcE59mm7xEFMpdP0EdV6NLMtwS4dgZVu
	 zJLnZf/wpyECQWtcGlP18L3Vppec8oECEuQJwV+ba72uZ2GIRw3nHo0QTUb4O1W8R+re/
	 j4diLQK3zkpLQnis9xbv+KXSBYnOM+oj83YAejltnEg534ujdk8kHgfePqdmJdqSZXHGP
	 WrIf4UPPZBeUAYFoHWgK4VYrB3hk4l3iwGwLdyyVVkRQktHYo0zwLbCwO3lTan0Fqvs+k
	 8Oh8nUAsGSp4+6tYk04iwY3EYVmwNbKmfc7OdvGAEr1XCkHuamiBU7xrLbj0+67k22w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194008;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:To:From:
	 Content-Language:Subject:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+v2SldNomoxh+jhdDrBcWivczruH24d0vNJCUbRySow=;
	b=PPI9bpaF2S4HO8aoulxyj+bfIJjBxtaVd7Up1BIa7sPjJRv7OCbaffvKXTq+oENv0z5q
	 Uzw8Kxclp099I5pHUc5cEegxR89JLjlyzZ4nIXBRjzMJwgUcQvPjWgdx8YnOMxIWe88fW
	 IpcjzDLxnLF9WyxwSMxamhAbuGrtpUr6Vi8Lg8BGTJ1UMIBL1Q3Cen+sWaybUaqV1FHgT
	 Ye8tbCtKdZsc06pmvbCYQQ1YWN9AnbCoAWnSdxCao3qLXAP+9XfIQEF/+W/kmZbWyrX8E
	 TABuuynJw9nwj1kozdTw5ApNd4sg+EskUI3H2rYyKv9hqlagstnnG0veiSAbwPS7h3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aerusso.net;
	spf=pass smtp.mailfrom=aerusso.net;
	dkim=pass header.d=aerusso.net header.i=@aerusso.net header.a=rsa-sha256 header.s=default header.b=Ru7RKWaa;
	arc=none smtp.remote-ip=208.87.133.46
Received: from steward.aerusso.net (steward.aerusso.net [208.87.133.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3BD606A32D
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 06:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA3BD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aerusso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aerusso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aerusso.net header.i=@aerusso.net header.a=rsa-sha256 header.s=default header.b=Ru7RKWaa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aerusso.net;
	s=default; t=1796193999;
	bh=T1yCXCwM7MDCD9ws9ENBjDhP093Zlssp30WoOYp+CFM=;
	h=Date:To:From:Subject:Cc:From;
	b=Ru7RKWaaehohkr4I6qKzKyNqHz4rarRoJtGM7V+nRniaFOj+Zq+ixg2lIJ5gs2q+Z
	 F1RVoNoNW0NhOQVI8j4LTp7vip/wFXLciuIJonxzsiAhD8ihveeKKDoCPAXx1br3kR
	 vxyahho8qXFZJ+gq8LOK2TfoVAsu/NMtn8qdc3GFx9A9x25/2sYdK7QxlP7pF1Fdc9
	 JVLlucDN7mjw5vQDL8FAm6K7WaLh65/7nbytpkv5EdSh9YdTfShitqYyEjqHNTde1l
	 Vi2xbFwBAJSA4haPhUN/Wr2+q52lrkHdQuqdlF/duMSAm1WN1NctCZx9nG66fM1fo1
	 diUJEKFBIfFeA==
Message-ID: <88e86072-779f-4ae9-a7ca-cd8dd5bc21ce@aerusso.net>
Date: Tue, 1 Dec 2026 23:46:38 -0700
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
From: Antonio Russo <aerusso@aerusso.net>
Content-Language: en-US
Subject: Confusing behavior from "config: honor file permission bits"
Cc: Junio C Hamano <gitster@pobox.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello,

116a417a61 introduced a permission check that claims to honor file
permissions.  However, the permission bits are not actually checked;
instead access(2) is used, which gives a materially different answer
for, e.g., the root user.   In particular, t1300 fails if you try to
run the tests as root.  This may be frustrating for people packaging
git (maybe they build it as root on a VM, or with fakeroot, for
example).

Best,
Antonio Russo
