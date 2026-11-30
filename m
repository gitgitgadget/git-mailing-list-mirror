Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059228;
	b=pEfUT1MmIKaAbjeVHg+tKyjnXR1/19VMhcNL4G7NBhdhXM3gp7sV15G8Xj7xUJdO0w0e
	 bMlWV7E/E0WZzVF2XxZgUZO6pdi2YmxJGzNNViRSETHpw2UeBPYhEOwDFtuhkgY1F+e77
	 qD9wPMSdyfR2m6jKEgdDmtQuIWpyZluFhKwDN5LVFHQv2cfzZIO+Az65O2ODxMl/x6hkr
	 ub5vBuBgXeaU3zzqkU0QPZ8gLyueUgsLyASMRxeakvaWLrA2Y2OBqAxpM06wAKzNRSEV6
	 NzbC58hNVIRqBVeyctaMyL5h/nbtGawCW1lfVMvsO9NEPrgAsSVvHwncnjIO3pjZybw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059228;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=qfqzr76dYNoz91zD2Cp1nPg2fq2SG1wmy0fWfyGElXM=;
	b=i7R5uubE97P44Ae4yzglTwmpLrj5EhnSYAWd3SD7claz4DbQnFi+2+zn4ucPTETJzJof
	 /28Fsk4TRMVVdRiyJyjgeB3pg0bSEy4C1dm4vhr8k33H3qqUwJbNuWhD7THLP4cSTfzAj
	 BxBqi0C7mpBqjJoBO5LAsMzELvNFGizvMHbMZGBbE35AXQITSvoeIRldR310emcace2U0
	 JSmWXczUyr+f0xqoZNCDSGKo2MMePgtKQCd05JiMbZbWLqgkY9YU2o56xi1bl0ux6Nnz5
	 tPE3C3tOgPPH4oWzReEzXhn8q3fjg0USyarMi3jl+73Fh1HNatsj62qCYD7VYsztDCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=ET9W0hjl;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 438B8606A334
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 17:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 438B8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=ET9W0hjl
Received: from omf18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7CB5B80B34;
	Mon, 30 Nov 2026 17:20:25 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf18.hostedemail.com (Postfix) with ESMTPA id D893631;
	Mon, 30 Nov 2026 17:20:23 +0000 (UTC)
Date: Mon, 30 Nov 2026 12:20:22 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "D. Ben Knoble" <ben.knoble@gmail.com>
Cc: Mirko Faina <mroik@delayed.space>, git@vger.kernel.org
Subject: Re: Prevent git reset --hard from losing data
Message-ID: <20261130122022.03eea291@gandalf.local.home>
In-Reply-To: <20261130121137.2fbafcef@gandalf.local.home>
References: <20261120145444.13061eb7@gandalf.local.home>
	<awC0MJDYS88yEtgm@exploit>
	<20261123160009.61bf0bce@gandalf.local.home>
	<CALnO6CBXGn4SneyZvSL6PztGBkFJ9r-PQnv3CkVL9CYvm4F0aQ@mail.gmail.com>
	<20261130121137.2fbafcef@gandalf.local.home>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 3ywcfy5enbbxxodbc815gyqqpm35f3b3
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: D893631
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19RS+yp06lxVdHGAFUDFsnl9YPSwF95XNw=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=qfqzr76dYNoz91zD2Cp1nPg2fq2SG1wmy0fWfyGElXM=; b=ET9W0hjlJ+SKwkFBVy+TqfJiypozANx6mBcXTqOb5ht0bE32O31TYNn0I6LqN93In5EWeiG/0aNHdQ5UcWyVUD8vlwCwGEW6VS276uYYr6k4WimLofD3v4n+4SE2GWEBWiAT3VGj/7NEqCBqs4VLUXKlc+Eot63ZjNhgqF3A1P4=
X-HE-Tag: 1796059223-165958
X-HE-Meta: U2FsdGVkX186B2bIYShT3a291Tfko2XUlzWmBUrHI/C/x+m1l98Nn622HjZEm8znhqkHX7KdUq/iZDheujYfvch6OaFySV8EYtf4UA8PgB1Mn8XyoKl3JtpvohIwuXRlWowDzQrjTMlzpZ88aWODI5JWnPbz/9e4cggQWKWO5lEFNohZ+forF8a9W3kW7/AFP05uf/SvMpYgO81N4kIWVYPko4ia94jMZE3zpBDUJ3dww3C6oOtHQSI3qwke4yN1ka+tZxI7r2RqbmXiQJoQqgrZ8GTKOSemhWcw8YIVExqU7rI1cBGb0SBY3J/E+aL4Za0tKXZZWLZoNbGCMLZkivHXhR/gt/ULBOQuPwnwgUVkMVvJFebpB1/ai1nnw4vl

On Mon, 30 Nov 2026 12:11:37 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> > Here a simple "git restore ." would restore the working tree to match
> > the index (which should be equivalent to HEAD), right?  
> 
> Hmm, I actually wasn't familiar with the restore option. Thanks!

Hmm, the "git restore ." still leaves all the different files that were in
the current change there. That is:

  $ git checkout v7.4-rc4
  $ git reset v7.3.6
  $ git restore .
  $ git status
Not currently on any branch.
Untracked files:
  (use "git add <file>..." to include in what will be committed)
        AGENTS.md
        Documentation/ABI/removed/sysfs-driver-uniwill-laptop
        Documentation/ABI/testing/debugfs-iio-ad9910
        Documentation/ABI/testing/sysfs-bus-iio-adc
        Documentation/ABI/testing/sysfs-bus-iio-frequency-ad9910
        Documentation/ABI/testing/sysfs-bus-mhi-devices-loopback
        Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
        Documentation/ABI/testing/sysfs-driver-lenovo-yoga-slim7x-gen11-ec
        Documentation/ABI/testing/sysfs-firmware-cca
        Documentation/crypto/libcrypto-zeroization.rst
        Documentation/devicetree/bindings/arm/ti/ti,omap-mpu.yaml
        Documentation/devicetree/bindings/bus/hisilicon,hisi-localbus.yaml
        Documentation/devicetree/bindings/bus/ti,omap-ocp2scp.yaml
        Documentation/devicetree/bindings/clock/anlogic,dr1v90-cru.yaml
        Documentation/devicetree/bindings/clock/clock-nexus-node.yaml
        Documentation/devicetree/bindings/clock/hisilicon,clocks.yaml
        Documentation/devicetree/bindings/clock/hisilicon,hi6220-stub-clk.yaml
        Documentation/devicetree/bindings/clock/qcom,gcc-msm8952.yaml
        Documentation/devicetree/bindings/clock/qcom,hawi-gpucc.yaml
[..]
        tools/testing/selftests/sched_ext/kick.c
        tools/testing/selftests/sched_ext/kick_test.h
        tools/testing/selftests/sched_ext/nohz_tick_test.h
        tools/testing/selftests/ublk/ctrl.c
        tools/testing/selftests/ublk/test_generic_18.sh
        tools/testing/selftests/ublk/ublk_cancel_ready.c
        tools/testing/selftests/vfio/lib/drivers/mlx5/
        tools/testing/selftests/x86/sigframe_fpu_portability.c
        tools/virtio/linux/device-id/

nothing added to commit but untracked files present (use "git add" to track)


  $ git status | wc -l 
1480

The above was performed in a newly created worktree.

-- Steve
