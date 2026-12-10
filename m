Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.187.169.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882951;
	b=0d5xoJHBEH/1mY8B8OvXd/TL2Zd9OFwyVvlrymNZQ2QkAsLHQmxMJA0KVhM6aM+Hcj+z
	 SQ4jHuEhRydgPMHLoSXOQe1DnLi0zjOXC9DtBYVJZpTx+nz5bq9wCH3s2reK2jvM29uy1
	 /05BWMSG6RprTq/SxE5QngVTsPqxAn/Y1FEkj1pQZXWlmXxrWETJn4Q79vfJvfYQi0Daf
	 +OXnagUNuCMNbZuXNV6F3FmzBWjg2AhYzxz61qE6norffoQT1C2/f4D3grOR/4JoMEouQ
	 buRK/iXOfp7SL6FiedmbBMRdJLNyyP8aC6aejUvh8rg37tEtLmW8PL+raw+q1T8N3Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882951;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=d3awpHrEJKMPi/9MUBLbEge9KXjf0uQpvQDvUGRDElo=;
	b=EZveHj7hIVNSzMJDvpWsJVE7jzbYxoS85O/3kFZ/XsbDdqEYdIeRnCkSPQfPx9LsHIgK
	 qV+ZLcWP8cRcz4znK2j06jYOFxQbhYGwtw/1DI29WzMMpnn+plBABGavtimkXQUSYYmYF
	 OhUnDOVdEQcesKR1qM2FJwmPQRwyJS0zRZXQ30QAtnMPxkpy4sTRSw4AlSM8KGeGhZHu5
	 FNyh4Gwh1PpI6HhUt2YbIcUPTrMGwBxYe0O3+HNm/NWUYqk1GbDoA/W/U0MLITwwt/Xm2
	 pY8jMiU9RNb4C9BPH07kNA7dzuNsp7dbaa0oCMHKJwkFVVOJGBGMlV6eMrC51wojDLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hogyros.de;
	spf=pass smtp.mailfrom=hogyros.de;
	arc=none smtp.remote-ip=185.187.169.70
Received: from psionic.psi5.com (psionic.psi5.com [185.187.169.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9AB606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 06:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC9AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hogyros.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hogyros.de
Received: from [10.70.30.207] (222-230-65-153.east.xps.vectant.ne.jp [222.230.65.153])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by psionic.psi5.com (Postfix) with ESMTPSA id 8C9B53F123
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 07:09:00 +0100 (CET)
Message-ID: <ac4e08e3-ec4f-46ce-b944-3cc9933cab5f@hogyros.de>
Date: Thu, 10 Dec 2026 15:08:56 +0900
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: git <git@vger.kernel.org>
From: Simon Richter <Simon.Richter@hogyros.de>
Subject: Making merges stand out more (or less) in `--oneline`
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

we need to occasionally look through a long convoluted history, usually 
with `--oneline --graph` or similar. What would be nice here would be a 
way to visually distinguish merge and regular commits, e.g. by changing 
color or formatting for the commit message depending on whether the 
commit is a merge commit.

Right now, the closest we can get is listing the parents' short hashes 
before the message and using the indentation as a hint, but that is not 
particularly great.

Would it make sense to add a format placeholder "print the next 
placeholder only if the commit has multiple parents" or "print the next 
placeholder only if the commit has a single parent"?

    Simon
