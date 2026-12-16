Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797460660;
	b=ifNjW8Pg7dONit+BotemYQ+hmp3PmsYtPfWtXRO532xN4r8z3qylmDT9IgFDjUBQ6kSC
	 09fhnX5yXKIoLWxfQZh3orTMAf8HbeTwYLwegMZVGI8SWRCELW5jzlzM4tsFDKs83PJTP
	 rAr9pdd2+EcUnSB+xtXG7bye2EEK5xW8Z88xF4fB4DCAHCJHtvqzFligV2UjooRW22dEQ
	 xS18H8T1EiknB3TODsM74wQKQWojhWT3s6h3DuYPI/Qq06tqxXmG+6+5qHKzfnrm4+rm9
	 y8agjNCeqjlTjr6eQj2AzqmWmNy7+3AKgsPNVZ6Sf4WPPX2hdcndkQXvXCC3CykHlmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nryCK5/fd66p/Utl95/gyntdB8qnCLoakbnNhRwmWqQ=;
	b=vEfPUJzUtsRQGCC2LHxtTr/0S3XW6cswHgEHohO9Q+EV/nN9Q4ZM5XsrDDn9XSRaumbi
	 At2zniTRYsJDIhItObejk1D3m6UTmvH5Bk6LCu+liI5qjDi4GQamXHFvKCl74L2X5pTW7
	 qyHeOQoYYlIA82CykJqfvg4J4ueGak3ZZNyenL7beNHzJjdHH61AsJK7VzO3Xd7yyJqKs
	 xm2LyB/nAt10oFz0hthDC21FYgQ7ugpbptk12J07MdLtP/88sRpOCcDEfVtIMGxSTL5cr
	 iPYbaltMzvw4WGyHYaPHWGiwLIwjOKpNDlrhfuf8ErIoy0zay5LPOSABN4vPRaGu4bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fw96c5dR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7D9606A31D
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 22:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fw96c5dR
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso78393a12.3
        for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 14:37:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797460658; cv=none;
        d=google.com; s=arc-20260327;
        b=qKkvhmVT+9XeYhK0j7RXKY45Au6Ep3t1AUjC2aC9NV+kxTWhi3MQ0FskBD3b8bNMOz
         L7X6TLCYg+x1WqrncOyIU7TpWxs+TZGyOr/guyuvsmgvpP/r6eYg8StWt2NDZdaJXuBw
         93cTxb8kN7ztva8wtP5NbRCxVR2XN1BFgcL/agFZxYvvTBTnQOWIGJGIJNn0RkHGw04w
         IaFx0wvKvFkUE2jI/x9Ljw3he13uKf1gpFLb6h4ZbUMTGIBH7q8m4/dkvK3gTWBRuTwI
         grHdaoouCUhU1vWwnFr13XZPD4afx0VOazX2RDsz/qq2s1+ib70PoWBPy0bzal3RTJRy
         lU5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nryCK5/fd66p/Utl95/gyntdB8qnCLoakbnNhRwmWqQ=;
        fh=h2zkunI3OA1sdIgImWL0iGiAicRPjDX3Iw4fUS0OO8A=;
        b=raL1EzVGD2SjCwI4BTNSDNzTYGIQLjkMCP9o7/FHbf815AYW1myHLjBtPhQSRpQyCn
         HYz6tM37SBswCqc+/nl8WADvc+nuI7wsQBJ9A909fbaap/2fiCbs+F/3fJMlb7/WrnaC
         zYZ/asNjprS9VmcRJqxttx89dbSRW1tYvxHF2y310/1l10UpTHmerN5rai61+vRhDPrk
         n6e0PYRCInJ9Q0F+qKQePM3Tsj/hbhNKLAWuTZTWHXYD06QlHBbNhEg11pYS9Iw3VHNO
         Y32jO3h00sy9KLfYQ3NRYmvlHS9hH708KHUqdAxdztxmiZV5WmnM2DnWdBFuE7KUm56S
         JOzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797460658; x=1798065458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nryCK5/fd66p/Utl95/gyntdB8qnCLoakbnNhRwmWqQ=;
        b=Fw96c5dRYN23rY+sDWJogf+fVjFCkKR1TxTFw7WGdcPaK5uVVloa0/Op4mtNxFV4uO
         fQFQmS9Ny0VIL+D1/s4mttV1G9uUeEOx1wuaSqYtHpV/DWEXAZVsJn1eUmjrloF3eyrT
         EXF51vJ4Yz/mSPcm2R5V3QMvKGOdqrLy0aqZzUY6IaOHpR0b4vzKvLiwxRc5LkVM5qQq
         ggFN3jowH6nXkinv2FR01VKJOxxiBS6MvWXLC2Vwd6vCsqyzjXxVMuafPXRZSOM34Lm0
         JKMe7YXZ3U1Rurd9P9cOpLRW8y96pRxvhlbjB8x8cmoSlmv/6IVyzeShMZUUUdLTMs4e
         o6dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797460658; x=1798065458;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nryCK5/fd66p/Utl95/gyntdB8qnCLoakbnNhRwmWqQ=;
        b=FyGhAljymrn42ap62Sc/96KPD3i18/RNy8g2FfoCmAtv1pu8PnSyaeFQqDUe7i31cE
         607ElJByll9CLnPRdLrTpijb7tjzwbiNQg1e9NNWxj6Fxw8Z9nNTLXZg6Qw3FzdBVSxX
         9L7cYxylXTlILu6535x0cOIv7ERgrIhrwgt7Rys67qRiCtTIi7OF2i8g2sXQYdK+ONSZ
         gY7zQoBN2YBAHuTlHLs5YIiE4uH3aq9WlUwDaLqiqIiOD/BthZN5tHk2v7PPebj48ReU
         UCfKQtns/tplIRq2RcdR7LXSmAFbs4xSyqQAQnsS4waZLUin40OleZFnTm0xvMEmdPyF
         UL+Q==
X-Forwarded-Encrypted: i=1; AL+hErEtsKoBfAZDkj5YyrZNOJbaiQTkJMBJBCrfick8AlzjSXW/SEVH0c1hcAah0P9yJUZUkvGxXqNKFEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTTN3vklQ7CrgBoDc/9GgnabcfirOz63QAv53XQOLkkNVV88Ti
	eE+D0mS86mn3ynw4oau5B1NfGycdUJDEzCCe2iLUo4NajkFpmekRL4wxLHElZDfxB2bjEzacvpD
	lN7aZ8bk5N35Z+wV/4ykyc0ISvqyfakk=
X-Gm-Gg: AZFdTZfvQIdZZvrGTS5+Gk5mMu3Dcbjv6C5towfDegNLekFXarAVgQ/HUUWVM+GVne2
	225w6QCe+uRG5JJoCxWUN9aimgTkBUexcGwIYz2k4ItvKp4+dFVZVX0eyQh0Ro72qaydyO2sjt4
	xxTvGSqs6Utv6f+O/rpfFy/kk9dKUIr2mzKIEv40VM8ugKyJSv6hTdDUccMc/Wqd3a7TpOABYUz
	2AXncIiZ4Rmon1SHGxb3Z7lAVEwYIc0KXu13L9sVWcl9aQtfMeDvc7tmiERp03T9emTSCXBvwqb
	WeO6Rq4GzfpZXjDb91XboICGtXN57ndWOC4/HiC1wWYkqqoc72oGvP0NFkAmRL7acgkQCyXfD0H
	tB9isXfMy3rWx7wOvsqFIlzgtJv6sgIiyISOFzZG7OVSW+DJAqXseRE55P3jwmzvlW+TomYlSgy
	q1squmbcENPYA18ilgcu08f7L7JHj4/DuQYwYBMwE5ptA9sBn9XP+BVOhGFASEkpH+7yoUhxO3i
	oLPnrKichjUvcs0EbWeit9zDQ2xCOagvDMpsld9FVHUn83/A8/Yt7wAKXJZZulcA8eGH3OGExyr
	jXfUTOKyQq9YZtilSwOEpkWCkK+SRag=
X-Received: by 2002:a05:6402:1f16:b0:6bd:87f8:c757 with SMTP id
 4fb4d7f45d1cf-6c962184344mr2543686a12.38.1797460658397; Wed, 16 Dec 2026
 14:37:38 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216160022.1947312-1-Frank.Li@oss.nxp.com>
In-Reply-To: <20261216160022.1947312-1-Frank.Li@oss.nxp.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 16 Dec 2026 14:37:26 -0800
X-Gm-Features: Aa3M54otUXAQW46Dtwq9m3_Vb9U58boAzs1Hexss5eyj5qYiC3q_q6k8ycYBmJs
Message-ID: <CAKxU2N9XvuXpxd=-jhyos5cWMhFYY+SZXBKZO3-Aoy9TeYdu9A@mail.gmail.com>
Subject: Re: [PATCH 1/1] dmaengine: ppc4xx: fix build error by moving
 ../dmaengine.h include into adma.h
To: Frank.Li@oss.nxp.com
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	Dave Jiang <dave.jiang@intel.com>, Peng Fan <peng.fan@nxp.com>, 
	"open list:DMA GENERIC OFFLOAD ENGINE SUBSYSTEM" <dmaengine@vger.kernel.org>, open list <linux-kernel@vger.kernel.org>, 
	imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>, kernel test robot <lkp@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:00=E2=80=AFAM <Frank.Li@oss.nxp.com> wrote:
>
> From: Frank Li <Frank.Li@nxp.com>
>
> The local header adma.h uses internal dmaengine data structures, so it
> needs to include ../dmaengine.h itself.
>
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261216060804.13VrDEkO-lkp=
@intel.com/
> Signed-off-by: Frank Li <Frank.Li@nxp.com>
> ---
> Sorry, I missed this problem. It was probably caused by a missing local
> patch on my side.
>
> Vinod:
>         please move this patch before or squash into the below patches
>
> commit e41543a4c5c7f3bd7877c46890f3677a3ae6ded8
> Author: Frank Li <Frank.Li@nxp.com>
> Date:   Thu Oct 15 11:56:14 2026 -0400
>
>     dmaengine: ppc4xx: adma: remove unused async_tx.h include
> ---
>  drivers/dma/ppc4xx/adma.c | 2 +-
>  drivers/dma/ppc4xx/adma.h | 1 +
>  2 files changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/ppc4xx/adma.c b/drivers/dma/ppc4xx/adma.c
> index 3a7350bed1f1d..87252c887c087 100644
> --- a/drivers/dma/ppc4xx/adma.c
> +++ b/drivers/dma/ppc4xx/adma.c
> @@ -30,8 +30,8 @@
>  #include <linux/platform_device.h>
>  #include <asm/dcr.h>
>  #include <asm/dcr-regs.h>
> +
>  #include "adma.h"
> -#include "../dmaengine.h"
>
>  enum ppc_adma_init_code {
>         PPC_ADMA_INIT_OK =3D 0,
> diff --git a/drivers/dma/ppc4xx/adma.h b/drivers/dma/ppc4xx/adma.h
> index f8a5d7c1fb400..c21b3d138ea0d 100644
> --- a/drivers/dma/ppc4xx/adma.h
> +++ b/drivers/dma/ppc4xx/adma.h
> @@ -11,6 +11,7 @@
>  #include <linux/types.h>
>  #include "dma.h"
>  #include "xor.h"
> +#include "../dmaengine.h"
#include <linux/dmaengine.h> is enough it seems.
>
>  #define to_ppc440spe_adma_chan(chan) \
>                 container_of(chan, struct ppc440spe_adma_chan, common)
> --
> 2.43.0
>
