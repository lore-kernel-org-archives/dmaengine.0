Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939525;
	b=vD3SJOKipnA9A5/sn9PypC9p8duXiHr6WgasvnAUGUqVsvF1/6Gy3pmrLHkHr+sel1IS
	 1tadose0JM7HukcTy89uUhhQbRPSut1MkijNVIkSHn5XwQBCHSDjsmmzEvXuluvd+hz/k
	 LBbiNHtjdXGv21Pq+cq6J+8IH70bc7TfX6aMIv3OIwJogVEHJWE5Vo1w9ENyN15ihPil0
	 yXHstbypfHLlul/ZLFKpbQGpGOj3b17DmEpfTTAa3gaCnpeCYF9poXUDHRQdukFi9OA5N
	 RQKkB6K+WZWrVRkLg2MmoWsHaTLE75aBg1Uf5+9CMTuql/dGRArhKdFCsHKEoMAjWbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939525;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=hgLSFFW4x7HImF2JlDOaPhnoWn6G79V98W+choo6780=;
	b=5ffLW8F2MN4dOINeMIjNH5f7Q7l9LuGNhtyhYfQINtHHb1HBrgV5u7hmA8wRAsBT0dfj
	 BJCXF/R+2yGGv+hrnxotv1PB+YSH8DYhA+6IyCVbBRu2JHzTNj6UbCRgUtaxo2KoOgPJ/
	 HajuIJUGfrTp+byzC1yLttYQBy7eVeB+3N0Jd5MEVNdgQ62odEXVer5KqyU108RA7ksdQ
	 rjXzbnHSt6ef2JEgNQCafh8lmHHdUSPpr3aq8tHFVdBx39DoOE3qyyBM2IR7pecX8HzvA
	 v0k8TMXY8jFkPjt3JBjuR7jJ4sf+uHtMInswb3SKGi6ABGOGFV2fPTvXxP4SW5ui1SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E968606A69B
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 11:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E968606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7cc81984fceso196793137.0
        for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 03:38:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939523; x=1798544323;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hgLSFFW4x7HImF2JlDOaPhnoWn6G79V98W+choo6780=;
        b=xApnBMQFVhPSjyzh+Lzuhpr28i3VArUlVyAo8UuvX+Gx0z2fb3Yqynh+YVtYkNOQn6
         Uf83nEit2zyT1eGKA4DWQ3H0RiiePiMvMkEJMK3QPQWvPLB4xtJWJg5dZ0jns+IYusVp
         9sBHYba6cMqKzHLp1wBJ37C+rum00rE/gOaFmsZOybljedT5puCbUKzNgcpEMsE7D90R
         X15z/vxNLRs7w36Sr7mbdJ+pe7UKQ8SK+9o/WgNZxYHtZdIsZJuEvKVDVMKOjng70qFJ
         dx1hklnlgjcg6Iu4rdm8ZhRaxSs/Us1rCDIcB4e1Nuad25MeRvVcTlT2aRXpUK4/Zgd8
         EY1g==
X-Forwarded-Encrypted: i=1; AL+hErFLJO1BlSX4Fp7PlLbOFSDvEO0hv6XA+am0VxmEj33mhr5oBBQ7ZujYUt8VfgMBYghmAFicVELS5L8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi2K6fJKrWeEjzpeOd/c6grL1oWKeIWlDLu7F6Jzip0Ik0S94F
	iyJ7up8prok6hTb+Oze7bkWZ8XJyjjB1TxlQO5okohiL6dIIH2aX+iEsRZIzTSs9
X-Gm-Gg: AZFdTZdwaIgPxJWuygPZnDchmSNaflby7/bWbbcVgVdt4gAePr9qR/SgZrkdVtm83td
	8bsfIbN4eXq0+lJhU2S1Lo5pRZc/IOTDTXcdGT+j+FGJsu3RtVcBZNuZidjDK+qhCogdynXNpuA
	sa/+9p+zkXNkLqmjY9uR5Ib5dcMgYzlFhEf6Pvcnf3IyyYX+lzNTxScWL+efMBtnZWlyzXoep3k
	Xj0pJUQRcIsqhEWQw/kphW6qtFfI8ijUfGPI0QPG9sns5IUhC/9KJMjAcCU7iitzEGN2wS1+fqx
	DKJM+4wy2HDUHv3tp72t3gMkrg78J/Ntyr0Lsy6GMA1RFDqEucX7Gq4PT2yBB+NFKiSLVB3aEkF
	X8mx5+3TiUpyOL7BSw4x3qkOsQ2SoLo5xsOjIuVwDxoMeNOrur6vEFNIlDFAiWLq4Kepc/fipWC
	1TRJ7495+NQQyub2uaPIQPtoZLoa1AR109zE7ujsdm2icxZ3Ev5xTle8T1xIwn196vUrkzcigj0
	eKWm05qRg4+TMcsZ7/M7P+3v7J+NPj25RYE4FiMjUN439rS5FfHRmiM1LnZhWmN65gJTSfEcxpz
	qR67VdNzzFnuKWFLJ+1DsyPScXlqE7fd9HtW95e6S/4uP6WhOXuExn6NahcgdJ/7zzntXSCb7sR
	m80tP5ST5hUgp
X-Received: by 2002:a05:6102:4190:b0:7d8:971e:f7e with SMTP id ada2fe7eead31-7ddbfeb2777mr353129137.2.1797939523245;
        Tue, 22 Dec 2026 03:38:43 -0800 (PST)
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com. [209.85.217.52])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd901cf7e3sm3347254137.0.2026.12.22.03.38.42
        for <dmaengine@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 03:38:42 -0800 (PST)
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7dbbe2c9569so208008137.2
        for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 03:38:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErElP7JV8PrbjFhOlBOHUaCvIR3aHYFWzIaV1L4anpL23c0EoW5Eqa8f+sJl/omSP4LfA1C+gJosqO8=@vger.kernel.org
X-Received: by 2002:a05:6102:c91:b0:7a5:7282:1994 with SMTP id
 ada2fe7eead31-7ddc004cafdmr339535137.7.1797939522462; Tue, 22 Dec 2026
 03:38:42 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261103-async_tx_dma-v2-0-3afc7c59362c@nxp.com> <20261103-async_tx_dma-v2-7-3afc7c59362c@nxp.com>
In-Reply-To: <20261103-async_tx_dma-v2-7-3afc7c59362c@nxp.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 22 Dec 2026 12:38:31 +0100
X-Gmail-Original-Message-ID: <CAMuHMdX=PpXyeDkY6Z2XtE856S37nnW-D6i4TiG0reCvQ39bKA@mail.gmail.com>
X-Gm-Features: Aa3M54pqL5jXAhHomzN4kPvi9mXp2oxHYdPm9AFeqs__nEQVXH6jmdkAFiZRYmE
Message-ID: <CAMuHMdX=PpXyeDkY6Z2XtE856S37nnW-D6i4TiG0reCvQ39bKA@mail.gmail.com>
Subject: Re: [PATCH v2 7/7] async_tx: Mark as Deprecated in Kconfig
To: Frank.Li@oss.nxp.com
Cc: Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, 
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dmaengine@vger.kernel.org, imx@lists.linux.dev, vkoul@kernel.org, 
	Frank Li <Frank.Li@nxp.com>, Dave Jiang <dave.jiang@intel.com>, Arnd Bergmann <arnd@arndb.de>
Content-Type: text/plain; charset="UTF-8"

Hi Frank,

On Tue, 3 Nov 2026 at 20:57, <Frank.Li@oss.nxp.com> wrote:
> From: Frank Li <Frank.Li@nxp.com>
>
> The async_tx framework was introduced to support asynchronous RAID
> memory operations and DMA offload engines that were common at the time.
> Today, adoption is limited, most clients use DMAEngine interfaces
> directly, and the framework's dependency-chaining and software fallback
> features provide little value for new users.
>
> Maintaining async_tx adds an extra abstraction layer and ongoing
> maintenance burden while serving a shrinking set of users. Deprecate the
> framework and discourage new users in favor of direct DMAEngine APIs.
>
> Reviewed-by: Dave Jiang <dave.jiang@intel.com>
> Signed-off-by: Frank Li <Frank.Li@nxp.com>

Thanks for your patch, which is now commit 05da8499983c6ec8 ("async_tx:
Mark as Deprecated in Kconfig") in dmaengine/next.

> --- a/crypto/async_tx/Kconfig
> +++ b/crypto/async_tx/Kconfig
> @@ -1,6 +1,6 @@
>  # SPDX-License-Identifier: GPL-2.0
>  config ASYNC_CORE
> -       tristate
> +       tristate "Async tx core (DEPRECATED)"

As already pointed out by Eric Biggers on v1, this makes the symbol
visible to everyone, so now everyone is asked about this deprecated
feature when configuring their kernel?

It looks like adding a dependency on its users

    depends on MD_RAID456 || DM_INTEGRITY || ASYNC_RAID6_TEST

instead seem to work, without complaints about depends/selects-cycles.

Gr{oetje,eeting}s,

                        Geert


--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
