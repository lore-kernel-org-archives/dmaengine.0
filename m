Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796721455;
	b=sY5zwbF+I6mN0MsrnUihPqQ9bHs7nvMJbo0CzwnxLH5KmgXXm2uAay0vh2JYW+NY5IAI
	 e9JaLvvNvMSHYwrpVyDXeP/gMX2JP3nWx4NMtiw9s1j5sgrjhV763rT/ChG1fG8xqjw6R
	 6tCvxksatteALGu4NxQx3WaSKnx+/ezL9VeNzNdOi+PM7VaiZBZt/2oXHC0z0OFjvfH5s
	 mO+J6fyH4uRPt216zTZy7MjTJ812velRCorhfvAl50awyNB0XFSbcQXNSvOBqReKWGxnj
	 0UVHnbn67PzQ9Cv4vx9k6IS30OnXPnBqV3guyaAXaBZHDo9yNI9J4ccrHBqDzq8+FBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+0vCJ8Yas0jfAUVZaaZSVglGj8r5jtohswdTABdz5Rc=;
	b=W5UGPNTRZTnMgM+It7Roqr3PdZNb5duCzLBVroesEfYe9wK6q1XtFzZ8M7m5JBw7NfaU
	 PR8kw1bhka3kgxUVny+UxiFqjW281DYn+KC1kmh2TnOArzx0oWjkXOq9jUrsmgQlCFVth
	 pqoAWp2FuGV6QxE7TWv2COcyTTVGm5US8XpJ9AvAYftSptkdGtS6RNqCfNpgBkBZ4FqxQ
	 dx4VaV5ZFVlxoZ3cxw8xfrpczCfMv25Qji/wwad9cv0XuJXOH50CEAPMtJ4ELfi7slUbH
	 0wHLhneeEexSV0uz85Jx69Ri8l7NhFaJFrTvEwxwkHnHdwkl7PZd8HeAOgSAqUaldXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4OEe+R4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C2AD606A32F
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 09:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C2AD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4OEe+R4
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-91c847584b8so8534346d6.0
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 01:17:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796721454; cv=none;
        d=google.com; s=arc-20260327;
        b=gHzdeKNZgajdQ/8gA5Rs0BBvaiL5QflyRQFqD0k37FujQShSZ8bnlEzrFhaqiqINhf
         IWEcYoER1WUKO0EfSRs9AMybZr/VAB3qSJlJ50VWr+98R+q9XDJUFfQvpzJAAYvNfmCX
         pEicuId/2lXO5H1olJsEsZj51shFsNibAagjM2du2h4PmSIUi36N/RiSvR9FOEl1dN+J
         aVcjiqHj4BQ2x6jA64wT6L2yCri/tbn7BzuZ4opcLllGLZrT8sHORQv3/JC+6YxNEPlT
         SYYfok/3TZbNl09IuDOlh/84dDEZml3CAU8mYDokt5sqmnUEACEwIKKSxFm651GRGEbf
         cy/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+0vCJ8Yas0jfAUVZaaZSVglGj8r5jtohswdTABdz5Rc=;
        fh=YRFzawcNKerSR6lrPy7aqjJ0PSyMfT00b0DoH/szWUI=;
        b=AmCJXC49w/+lsHlxSau27Rpa4cvLVtn6AlLGv09taiE3F6nQpNWk3XDQ8NeX63DC4V
         upQUOmjOGW0mxIl23OfNkHCnzp8z/AnrqdUPe/84t6RmXSfUAvUpN3DY1wLRoRTmmdS5
         mfTEBRbRjLuUxbDD9oUlx6fzLIi6mGxEZr7hrezRwrh9wzrfMYKM4z4Q9l+n0SgK40EC
         SGcMRCHeuScPC/O32R6dZ/y0ZgO6RIr74wIz4+SPhh/C+rMv3CgVrv9BwoHtcGjst3e5
         x6s7HJJK6Xgz50BdutyGJNr6lk5SM6dqM19PglpCTbT2z4ggykilru1ouCSEBohWJ8QR
         k9sA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721454; x=1797326254; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+0vCJ8Yas0jfAUVZaaZSVglGj8r5jtohswdTABdz5Rc=;
        b=w4OEe+R414kwxtBIj2YjpFfVPjACwbkINGZEANaBTBlewMFqVgFi7f6080DOilsEgu
         +jYR4mtjNiUpW/c3qzaqFQo7hEZMi3rM4bw+jnzstMg70VGZshn8kRh89caWGXkdaEDv
         Ugf71k3UwlQxZw4GrLqhEfoyUDKTbtdyRtKzXTUWFqRy1hgVl5aQkEu27ItkVOZuknI1
         pjITFkoQdKU1whPSvgmwqssANAxLqQeiDTUXiaV8YLw4c5QLc1F/izUs6WsItyQVoFWB
         KnktVTfTdwYkbPJ4vsimvpL9HcbSopfGGhIr46TsJCqV3yYhVaU3syenPbh36D0fuJ3L
         3sXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721454; x=1797326254;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0vCJ8Yas0jfAUVZaaZSVglGj8r5jtohswdTABdz5Rc=;
        b=V4B8CpKuzMsEhr7fUHdrNeGqvAfCmRgCnNxhVZeIWPdP3u8XxZ4Ye7f1aZHC1Ac+KA
         ltrsS/Cuk5V3sX87yqq4OxdrektMXSxVmMptXcOJdzasXxR2ItQaW2y7ZyvKpN363dAm
         dErwe+St5Honfdbgnu0Ka18YEfFdD8PJb5CQeH43IYG4YhDMrz2Q0dy88mayZvLoSmZQ
         ua/7baoYW/5erPaKLf+MepyjKD9bfTxhTFMiM3g4gd66xEfRAPu1RYn0yOQtJ5mb10ve
         tnyOevyMm7+Besd73FOwa30cjAwJXyaqunpAqSsiDdCr2b4IzT1NMiznlbDX2GUnjrig
         F9yQ==
X-Forwarded-Encrypted: i=1; AL+hErFE/OqEL6i/ymPDw8VDMwkWjfMzv3t2MlrPkIaaR6osMRYJ1VKWCC0FRJTRcFOvLSDvcMb2+7kVEMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuJ1X0lkhjek9/RGu+06jM7QPz5qkW8d6D+he+Qv8FBW9nhiJK
	hHYAlA2FukjRHmvkB6B1v01UotstsDhNVMgpMBqT1FZ2HKOClYUnOv8H3/YGAPnMsm8u5ZYI1dh
	lnptoQGMVyyoUkumhzGyLRf9JBxprbzE=
X-Gm-Gg: AZFdTZey50PZplqo7dF2ApSkEwrxkbZl0fz7WT6pwVC7wFQ/TxZqTswJBebIHkE7BjC
	J/3FNBFKhUyfXLJ0L1e7ZBNeJTOsXDEMTOGNMnvqA6jU3JdNAsZT+CLCx6JIIGNfQVrFwRS+N4W
	/CR2UUVigFwFdTB05MjZaXI4DhG4WzL/g0RUBGVkU8oVwiWk8B3y2BSKIe6A4xQQlg1J0fY1ro2
	uyRBH9SivtNtxCdHEsYqgYxeHYOAYP4gpUWm6syuvE7BXu+6O3c9ImfIQ1niE+6wriATRyEPNm+
	Bf9KNdzj4u8qNtxU+UbqiiPTN++vXh+P/a+Kl8GidfY9cUY1fjpC1r9samyiD5xzQU6rDvgCYca
	365/fBcu5YlUz64EK+kNMM07m81xALCYS8mXt
X-Received: by 2002:a05:6214:4b0f:b0:923:b3b7:4b76 with SMTP id
 6a1803df08f44-923b48824aamr28991586d6.7.1796721454096; Tue, 08 Dec 2026
 01:17:34 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179664250136.7144.6299811304789215638@gmail.com> <axbYEr-KBWZPRSr8@SMW015318>
In-Reply-To: <axbYEr-KBWZPRSr8@SMW015318>
From: Wang Haoran <haoranwangsec@gmail.com>
Date: Tue, 8 Dec 2026 17:17:23 +0800
X-Gm-Features: Aa3M54qhTpDdtoZZQCVclkxQq32DtkJoRapby4ZejhLQR5RN3F0KUi0CQFJjWnY
Message-ID: <CANZ3JQSgvnAHjjn46Do_nJ-ssRakY5OHGStiO1Z_TeQFStE9JA@mail.gmail.com>
Subject: Re: [PATCH v3] dmaengine: loongson1: reject zero-length sg requests
 in prep_slave_sg
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Keguang Zhang <keguang.zhang@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	Frank Li <Frank.Li@kernel.org>, linux-mips@vger.kernel.org, dmaengine@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes, that's cleaner. I'll move the fix to dmaengine.h for v4.

By the way, apologies for the noise: I sent two different mails labelled v3=
 by
mistake. Please ignore the one that still carries the issue_pending()
guard. The correct v3 is the single-patch version (only the driver-side
"if (!sg_len) return NULL" in ls1x_dma_prep_slave_sg()).

v4 will drop the driver change and instead reject sg_len =3D=3D 0 in
dmaengine_prep_config_sg(), the common funnel for dmaengine_prep_slave_sg()
and dmaengine_prep_config_sg_safe().

One related things that I=E2=80=99m not sure whether it also needs to be mo=
dified.

- dmaengine_prep_rio_sg() calls device_prep_slave_sg() directly and so
  bypasses dmaengine_prep_config_sg(). It's a niche RapidIO path. I can
  add the same check there too if you'd like it airtight, otherwise I'll
  leave it alone.

v4 follows shortly.

Frank Li <Frank.li@oss.nxp.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=888=E6=97=A5=
=E5=91=A8=E4=BA=8C 00:00=E5=86=99=E9=81=93=EF=BC=9A
>
> On Mon, Dec 07, 2026 at 07:21:41PM +0800, Wang Haoran wrote:
> > dmaengine_prep_slave_sg() forwards an sg_len of 0 to the driver
> > unmodified. ls1x_dma_prep_slave_sg() does not reject it, and
> > ls1x_dma_prep_lli() then builds no LLIs (the for_each_sg() loop body
> > never executes) yet still returns success, producing a descriptor with
> > an empty lli_list that is queued as a valid transfer.
> >
> > Reject sg_len =3D=3D 0 requests early. A zero-length transfer is meanin=
gless
> > anyway.
> >
> > This issue was found by static analysis.
> >
> > Fixes: e06c432312148 ("dmaengine: Loongson1: Add Loongson-1 APB DMA dri=
ver")
> > Reviewed-by: Frank Li <Frank.Li@nxp.com>
> > Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
> > ---
>
> Can you direct fix it at dmaengine.h to avoid fix it at every dmaengine
> drivers?
>
> Frank
>
> > v1: https://lore.kernel.org/r/20261026115113.3359939-1-lixicaicai@gmail=
.com
> >
> > Changes in v2:
> > - Split the two independent fixes into separate patches, as Frank Li
> >   requested. No code change.
> >
> > Changes in v3:
> > - Drop patch 2/2, the issue_pending() guard. Sashiko's review noted tha=
t
> >   rejecting zero-length requests here already makes the empty lli_list
> >   unreachable, and that the guard's early return would wedge the channe=
l
> >   by skipping ls1x_dma_start() without completing the descriptor.
> >
> >  drivers/dma/loongson/loongson1-apb-dma.c | 3 +++
> >  1 file changed, 3 insertions(+)
> >
> > diff --git a/drivers/dma/loongson/loongson1-apb-dma.c b/drivers/dma/loo=
ngson/loongson1-apb-dma.c
> > index 10a1920ff6c2..d24331292d49 100644
> > --- a/drivers/dma/loongson/loongson1-apb-dma.c
> > +++ b/drivers/dma/loongson/loongson1-apb-dma.c
> > @@ -297,6 +297,9 @@ ls1x_dma_prep_slave_sg(struct dma_chan *dchan, stru=
ct scatterlist *sgl,
> >       dev_dbg(dmaengine_chan_dev(dchan), "sg_len=3D%u flags=3D0x%lx dir=
=3D%s\n",
> >               sg_len, flags, dmaengine_get_direction_text(dir));
> >
> > +     if (!sg_len)
> > +             return NULL;
> > +
> >       desc =3D ls1x_dma_alloc_desc();
> >       if (!desc)
> >               return NULL;
