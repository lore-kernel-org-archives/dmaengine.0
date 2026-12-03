Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318106;
	b=MHO3BdYoe7NsIVJkyQeMao0UQ8Tbj2CF7NO7P6TMPH44xvr2c4Ipt5cRMRJXCX+0OS/8
	 +c/Yf1Vg1IQqTfBM9sqQ7U+XjR4jeXw08HCGQHYmUYpa81VmNt0vLxToHOH6RGk2+BPiS
	 p5WAmDx+ZMhEvPGRA1ixc8/Ep2YriUnDfWx3jQ2G3T5O+qDsZWGamRWLlSrAWZp0Qc3np
	 fxnqmslbYp7nya7kOIrqE/RCpYX9aFu/MabJolWbPCbQunx8BS/eOBM8eE7luDlzeqnng
	 WC+kKBzOCAAc39Fv+QyfxM6O8V86g8c404pEqH3zCAP+DQyIbrA5SgiMWQNN2S0/dNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=CL79l7vhJRYC28dZMB0hWpwaKvufnQgaRslKRKDobq8=;
	b=1D9G1mwHgBE2rK/RGVXwh16S/H94AbvEzcgo10CpziCMyiyV65vVVkX+Abqr5g3m3uaA
	 uhZlygDlimhDgLVnW/xkPxVXYgNXPbbYPUvgSRVsOa5fLZ270P1jPFrY8KWVMERXjYWt7
	 romPTl6EQtIWxylLlFiFS42Iv920g59tmu3MjfY6iY+drAu1mbT6D01yN+1sdPGmvoFxG
	 XzkJovlGteBYn1X2uKZH3jm2uqbTXGZkswgUNiEa4FHmrpBACB3WmsiirqYPRGYTFmqGV
	 w9PkwlGjvq6tHQ9WxY/W/1AVFZmUcKCndTzkPKKm4OxKWKsPXf8iA/6pvYIwTIFSe4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jQfUkQ/d";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1302E606A33E
	for <dmaengine@vger.kernel.org>; Thu,  3 Dec 2026 17:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1302E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQfUkQ/d
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso833003a91.1
        for <dmaengine@vger.kernel.org>; Thu, 03 Dec 2026 09:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796318105; x=1796922905; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CL79l7vhJRYC28dZMB0hWpwaKvufnQgaRslKRKDobq8=;
        b=jQfUkQ/dFuG/Z0oNMI0MTC6rg/HA/tFogrohHtaVeYPHpDPpIepL4XXhP7tZXBES+4
         vrrDJo60+D9tcodir8hfy1Zfn3YgAvFdO7WaZHb0X2COyqcsXsb4qFtCZpEDQoBjWIga
         2TIK2i06gs/eIhd/VAO/8DtDn7Q+gVkBiViP0OvBtbBqprFk7Y5Wk7s45zVtkn2mHCSR
         KopX7zjp6JqqedyXNZy3cLUy8DTXSyFaiuHVCtSENts47dw9veaMlrk52M3KZo0+Qafe
         Zv+lTievg4FaeM3SrAeWj/RGsN50IadJvJCfNQ6AOE9ObEmYgj9ej2Uw/npLhyse7QSL
         vABg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318105; x=1796922905;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CL79l7vhJRYC28dZMB0hWpwaKvufnQgaRslKRKDobq8=;
        b=bBmoE+DBQp7SRXnOvelcke/4uAQnuDZ0LrMd5uXtanZrlzVFTXgRY7M8pgJAYPnMR1
         6EdVfLvCsR25KFgHt/BF1A+15jUDQU3J76Ch74b1uuBgAnytHXPK20degjG3OQxKeKX/
         0IrKr1Lo0Fqxja5rFVXCg2iXpRsMny2jaGebgNco4QUWjChzzZhT9GYgkyYsEiA/W5jG
         VWLUqaUplZd2hPiOGsXIQxk1o5kMPPUgirvbZd+VzexEMzwNBdS3ygNLzzlSvouOK6c6
         rGXugVQcnIjeL2iqfUfIAJaaGhucsZy4e1AkZwBmv1t6D9wuH4mTZJL8wT4vjtGuRAlq
         udOA==
X-Forwarded-Encrypted: i=1; AL+hErF1z1steTbxuhiPUPq9+gGxCJvGQUwd0Zu1xnQayhsxID121GIEsY9C1aBv0yxIFkPTZiWNdfZaG/Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/62ozEePCNCl/idK2vXiu0NBFacgE66z46xUlIZcQKVxve+Ueq
	4WjuOFsyrWDHC1K2ITR2u71pjLYfst+nId4rANOuTNe+imLr4QXLx0w=
X-Gm-Gg: AZFdTZdt5w7jKaMY//VCiVTX2GvdGdTwkEKSHkuzeMA3NwKwODK4pWK0VSiNy6cOm/+
	TX0z8iwOdPIF3O7GcJ2mUfb2ICYlEElzJ4BGMLaTte5alFgI27xQE74blJUEkDOKMur66I5V4jx
	Pi/is6ZE6QovidEQ5G54me3X20ARD9/boRg+41yYhbFYSzcE6a/pXiuoG4Fjbpc3+4ZpNNtYBI2
	7c1JrIKYYVa+YJtR91j7CoxlPs0mUJ7GN+8rbixT8Rp11VntH7YC2Cuu75ywPH//5A/dyWDOuvp
	YVzSBeLjRPyYIfXda9E84nBqx4HfsHN2rY9oc6A+o/JqFIKvHnwwudDPX2G1KpbNZuISW/OF7S6
	nGOmgvJOAjjrvXC7vBPuYX9IMJaJhfYiuQPRJaYBBI29IGtzPUKa1Z6NvNJ1/XKsQ5t3DcBUUPJ
	b18z5LT/TmVyaPvYNFn4AyH4+qlHac69ol4AQcHBJy+rhRrOHbjovpFeXEi8NYzv5h0z3KNCwuZ
	Vu761MXKcUrdh8QrOpdHnYvhy1j4nf9lx13kGl/3LgSai8Jdb809J8uGZ21//C/rCym1wac9XJU
	XYLm8saHuWPIwUuVyohnSHB8oDc5OnGKY6zR5Zhp7ptxihZUDFZkmWO99phmGC7AoJ9h/ZIA3tY
	KgH5aPg==
X-Received: by 2002:a17:90b:184f:b0:3a8:786a:cfed with SMTP id 98e67ed59e1d1-3b5cb8698fbmr1748423a91.37.1796318105231;
        Thu, 03 Dec 2026 09:15:05 -0800 (PST)
Received: from smtpclient.apple ([2406:3003:2002:639c:98c9:2a07:bd34:e694])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c79a37b1sm5240767a91.16.2026.12.03.09.15.03
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 09:15:04 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH] dmaengine: dw-axi-dmac: Fix channel unregistration on
 remove
From: Yige Jiang <yigejiang86@gmail.com>
In-Reply-To: <axGih9WWVJHyeLHk@SMW015318>
Date: Fri, 4 Dec 2026 01:14:51 +0800
Cc: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>,
 Vinod Koul <vkoul@kernel.org>,
 Frank Li <Frank.Li@kernel.org>,
 dmaengine@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <1A2D71F0-CB96-4E88-866B-92347AC50DDA@gmail.com>
References: <20261203032057.d20d61d8715f.dw-axi-dmac@gmail.com>
 <axGih9WWVJHyeLHk@SMW015318>
To: Frank Li <Frank.li@oss.nxp.com>
X-Mailer: Apple Mail (2.3864.600.51.1.1)

Sorry for that. Will do so next time, thanks.

Best,
Yige

> On Dec 4, 2026, at 1:10=E2=80=AFAM, Frank Li <Frank.li@oss.nxp.com> =
wrote:
>=20
> On Thu, Dec 03, 2026 at 02:28:00PM +0800, Yige Jiang wrote:
>> dw_remove() deletes every channel from dw->dma.channels. The managed
>> dma_async_device_unregister() subsequently walks that list to =
unregister
>> the channel devices. It finds none, leaving the dma<N>chan<M> devices
>> registered and their chan_dev->chan pointers uncleared.
>>=20
>> Devres then frees dw->chan[], which embeds each dma_chan. Reading the
>> remaining channel devices' sysfs attributes can dereference freed
>> memory. The channel devices and their per-CPU counters also leak. The
>> list was already emptied too early before the conversion to managed
>> DMA device registration.
>>=20
>> Keep the channels on the list and only kill their tasklets in remove.
>> The interrupts have already been freed, so they cannot schedule more
>> tasklets. The managed unregister can then clear chan_dev->chan and
>> unregister the channel devices before the channel array is freed.
>>=20
>> Fixes: 1fe20f1b8454 ("dmaengine: Introduce DW AXI DMAC driver")
>> Cc: stable@vger.kernel.org
>> Link: =
https://lore.kernel.org/all/20260727211146.D154F1F00A3A@smtp.kernel.org/
>> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
>> ---
>=20
> Can you combine similar fixes of the same subsystem to one patch =
series
> next time.
>=20
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
>=20
>> Based on dmaengine next as merged in next-20261201.
>> Compile-tested on next-20261104: arm64, GCC 14.2.0, W=3D1,
>> CONFIG_DW_AXI_DMAC=3Dy and CONFIG_COMPILE_TEST=3Dy.
>> Baseline and patched objects built without warnings.
>> The code changes are the same as in that build.
>> No hardware or runtime test was performed.
>>=20
>> drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 7 ++-----
>> 1 file changed, 2 insertions(+), 5 deletions(-)
>>=20
>> diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c =
b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
>> index =
7520c78f55ccf69294fdbc055d683469cf8c3078..cf8c4403d7ddae3bd0f3028098346e9a=
0a526d33 100644
>> --- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
>> +++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
>> @@ -1630,7 +1630,7 @@ static void dw_remove(struct platform_device =
*pdev)
>> {
>> struct axi_dma_chip *chip =3D platform_get_drvdata(pdev);
>> struct dw_axi_dma *dw =3D chip->dw;
>> - struct axi_dma_chan *chan, *_chan;
>> + struct axi_dma_chan *chan;
>> u32 i;
>> int ret;
>>=20
>> @@ -1655,11 +1655,8 @@ static void dw_remove(struct platform_device =
*pdev)
>>=20
>> of_dma_controller_free(chip->dev->of_node);
>>=20
>> - list_for_each_entry_safe(chan, _chan, &dw->dma.channels,
>> - vc.chan.device_node) {
>> - list_del(&chan->vc.chan.device_node);
>> + list_for_each_entry(chan, &dw->dma.channels, vc.chan.device_node)
>> tasklet_kill(&chan->vc.task);
>> - }
>> }
>>=20
>> static const struct dev_pm_ops dw_axi_dma_pm_ops =3D {
>>=20
>> base-commit: 2e02fb103be058cf8b2fb24112a74a2715e090f0

