Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753914;
	b=ByhLYzwO7Ctga+BJk9w8wB2ONfFxqW2vH3eG3e7tOgk6rRQRXug0Ojde9laLKBmjLhke
	 q85e9DWLCDPTyembb6t4EEBF6UpMAIwHfDRvVULTPVTKUbNLJrJrCBeTktG42oBsWDByn
	 1oPswpDMxDOXPWc99mrWNfBo22/ymmlFGw+K396Kq5VAkq73YZLDkbwL9IqpxMKbJDUWm
	 9bvz3ZS8L9ZyJtRLCwwL2RtfCARrbe2wgSbQuZoZ7methe2/sy+GFSmWOS5CuM0QgFlKS
	 QXD3LdHfj3DVlyrO47/sXklfIT4XWCZ3LkXZZyip2DSlgsNxwBcaa7peG93fAfuTSiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=7yp5E0om0urD2ApjNKrS/+mNFncSv8N4/2hyCE/8XeA=;
	b=QKcvJ3iTNYsgWR6FTWlMrso4Udah4mGNE3TGmQK9Qgvxw7jfhkxdi5gdxQMkvZSxmlCf
	 Fn0qE9YOqGCr8d6ZQGB4Phw4vzPvLh1XUA3wFYOLjVKdb17NTSkEXOQQBqSsYtX4iGCve
	 unOA3CJZpM74vmGqwsdhCe77IKvjpD6motA4UfCjoMNqkgTIpy4imdPm60LpaEG9B1AL9
	 5g98+rLcjT2R21t2JG6bvguWm6rmkru3FRZjZ3kJwY63H2wm93W99lv80g7EKA3y0O1C0
	 RSX2UdihzuZazn18WqBRBaGpMKl9yKI56BXMogjIMfJrw5Q0vck5sHhQDIUNQo7TToQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H3rHYLnb;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39903606A330
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 18:18:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39903606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H3rHYLnb
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so47138a91.1
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 10:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753913; x=1797358713; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7yp5E0om0urD2ApjNKrS/+mNFncSv8N4/2hyCE/8XeA=;
        b=H3rHYLnbJxlPcgtPUQtXTCsdwerNAVPp+7WQlgY5ETn3qTgyuePoceNjbPiMqu0v2D
         7ZWLqBych+cNofkt2MjbxXe+YoTycjxiaFaTydkSdHQOjdq4sHRVApRzGqs+4k1P2vaW
         /twA/1UHDzTfRunTm0mKZn33OhOMxhMHh6IqsxqKldKmrJhnNkmF06D1T8+ek2MwEDDp
         khCPJ3cLIL/RxMGRpPXSZbkYG6mKstle9ZOcstSgQY86TLKWnwVkM3r9edFLy3HhS8iA
         vx2+7lu8jytNzjkcscRdPqvPqQXXZ06GJyNKUnSMuWQvWGbKQ6vTAQdWd6wST3mjAM01
         PYYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753913; x=1797358713;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7yp5E0om0urD2ApjNKrS/+mNFncSv8N4/2hyCE/8XeA=;
        b=ANLKDvTz6iKSZuzOpXvJOQdKGjaulhusqGdtkq+Ca+wLT8zOKHjAYO6L/gP18jpCtg
         CeRJzb+C8OAiOz4VHVKV2k5yFgvMSPrT9KgDeJrPzBNfIzHcyisyQgcjeQ77Deh94Ouv
         HTiJFrTlKzI8OSmSSiyTmZQtGafdzT1OW+8S1mc1jLVOS+cor7HeNJyfM4pAePf8cwEH
         vGFvxlh+VH1DYTmytM1078S/80vBRskot5Izs/VV62vXcq/SJmtXGvdLb7fav2BcZJJK
         1E3sQP6EEPpvAEHf56qk23o2Qqzwav00byS/wh8zciMhRWwft9P+jDi9ai1LS1eCTBrv
         rKeA==
X-Forwarded-Encrypted: i=1; AL+hErG6y4i5m5lxn7I8ln0s9orG7Xl1VetKssF/bCiWZx5haIpLUe2fTveapXjqZO0RwImcb4txuHWHFPc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVTQOR3/pClkB2AeAwZc+4nEVswVb0v0Vf+qI+C6HcbVQ4/Cq6
	vHrx7W+FyTmAFaVWIpLzgcFhIBMDHtbhOHBphxAVHDItmU/gKcOkhLA0
X-Gm-Gg: AZFdTZfRhchUkezq4ZFElG6Azurg2La+ibVZof3uY4Y+WIgvDEi7xTDuq9d2IlcxiWH
	f4hGl3EXoKWYfM4hVgsLZFxNBUdHzPhqiSeTfNi38xkG3mrxXhIIoAd8Fi5+FM5Ruut20Fmjsca
	0Q5PuxCctEVvxQs5CkpgQyYwXC9CfRbTzrBNEsl0emxnmVewon7YH1ZLnkbyESHJQW322YyWTBH
	rZpspZPOwJ2L2X6mQPFRSrKOlifFh3xuDmBYedk9d28QuG0C+Kva+/lpBj0cJ+QcWT/m1g6Dqps
	OXElyS+sE7Dup5nkmc+zTuIoXVYEaejyowghoOzKBm1LeSsw+o59XLksl1XeOJfTdZj2r1+Bg1D
	2vx8OXjytRcS3ngTIploPuhXuX29+DP7mI5tFogojZvs4N+PdWoBmkfI/wgB8fnoVV78E76oRj2
	EYDEMb/qAX2fgVtdC02npph9FhTtv8cZA7iReP04PtpodsB+ityWClN9PGkUXrh2Vuwu3rdjxhv
	r6E1JZ6XXHL/0q5SXA8idMn0L0jX/qM1zBu1dySuMclsFdbZpW0RpzPOrRsolCPEigHL2qiGkcy
	CEIW9HPswFsZUmlWhquEbAshaY5ENjZxipr63UjYgOaA/DHsCpkxP5N2kIA=
X-Received: by 2002:a17:90b:6cf:b0:3b7:e57f:ba82 with SMTP id 98e67ed59e1d1-3b86f6f7d82mr397909a91.29.1796753913215;
        Tue, 08 Dec 2026 10:18:33 -0800 (PST)
Received: from [127.0.1.1] ([186.153.252.80])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8703a6915sm277046a91.2.2026.12.08.10.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:18:32 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: correctmost <cmlists@sent.com>,
 Mika Westerberg <mika.westerberg@linux.intel.com>, dmaengine@vger.kernel.org,
 regressions@lists.linux.dev, vkoul@kernel.org, linux-i2c@vger.kernel.org,
 linux-gpio@vger.kernel.org
Subject: Re: [REGRESSION][BISECTED] Lenovo IdeaPad touchpad does not work when
 idma64 is present in initramfs
Date: Tue, 08 Dec 2026 15:16:30 -0300
Message-ID: <179675379010.7778.4448134525128150564@gmail.com>
In-Reply-To: <axZ9L7RaWLgN6yt8@ashevche-desk.local>
References: <20260204123107.GN2275908@black.igk.intel.com>
 <5ed53c66-69e9-45e1-9b89-e3d555ff412c@app.fastmail.com>
 <aYNHeqYYa9ixrksM@smile.fi.intel.com>
 <e7a0d992-ed5c-4435-b567-e0b873360a48@app.fastmail.com>
 <72c71247-8b54-4820-b25d-34f659e7f957@app.fastmail.com>
 <20260204153402.GR2275908@black.igk.intel.com>
 <0d13a547-5f4c-4d5b-83e2-3530469d36c1@app.fastmail.com>
 <20260205103129.GT2275908@black.igk.intel.com>
 <1654dd48-c86b-4756-82cf-d1fec5732d60@app.fastmail.com>
 <179648820320.14288.1822100622136732138@gmail.com>
 <axZ9L7RaWLgN6yt8@ashevche-desk.local>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 11:32:31AM +0200, Andy Shevchenko wrote:
> On Sat, Dec 05, 2026 at 01:30:03PM -0300, Javier MV wrote:
> > Two things I couldn't verify, in case someone knows or can find out:
> > whether the ITSS inverts IRQ 27, which would make the idle line read
> > as asserted, and whether the firmware routes pad 82 to the IO-APIC on
> > purpose.
>
> You can add apic=debug to the kernel command line and check the flags.

Thanks, I did:

  IOAPIC[0]: Preconfigured routing entry (2-27 -> IRQ 27 Level:1 ActiveLow:1)

The IO-APIC treats a low line 27 as asserted. With RXINV = 0 on pad 82
and the touchpad's line idle high, the line can only read as asserted
if the ITSS inverts it, so that step is consistent, even though I still
can't read the ITSS bit itself.

> A missed one:
>
>  - Push OEM to fix the BIOS (unrealistic, I think)

I gave it a try anyway. So far I know of three Lenovo product lines
with this storm on IRQ 27, each with its own BIOS:

  - ThinkBook 14 G4 IAP (21DH), BIOS JFCN51WW, Alder Lake-P, FocalTech
  - IdeaPad Slim 5 16IRU9 (83FW), BIOS PFCN14WW, Raptor Lake, ELAN
    (correctmost's)
  - XiaoXin 14 IAH8 (83BF), BIOS LACN42WW, Alder Lake-P, ELAN
    (runzi.wang's report in this thread, 2026-06-27)

The changelogs of the later releases (up to JFCN51WW, PFCN19WW and
LACN44WW) don't mention the touchpad, I2C or GPIO. I asked Lenovo on
their forum to clear GPIROUTIOXAPIC on the touchpad's interrupt pad,
and asked affected users to post their model and BIOS version there:

https://forums.lenovo.com/t5/Other-Linux-Discussions/I2C-touchpad-fails-on-Linux-irq-27-nobody-cared/m-p/10056794

runzi.wang reported that acpi_osi=Linux fixes it on the XiaoXin. On
the ThinkBook it changes nothing: pad 82 still reads 0x80100102 at boot
and IRQ 27 is still disabled.

> >   - The same, limited by DMI to affected models, if a general change is
> >     too risky.
>
> Maybe. But it's already quite a long list of the machines and in some
> cases the IOxAPIC RTE is not #27.

If Lenovo doesn't act, would a DMI quirk be acceptable as a stopgap? If
so, where would you want it, and what data per machine should I collect
from the people who report?

One caveat on any fix in pinctrl-intel at probe time: on Arch-based
distributions pinctrl_tigerlake is a module loaded from disk. In my
failing boot it probed at 2.917 s and IRQ 27 was disabled at 2.980 s,
so the routing would be cleared only ~60 ms before the line is
disabled. It would only beat the storm reliably with the pinctrl driver
in the initramfs or built in.

Thanks,
Javier MV
