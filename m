Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486306;
	b=C4fBPx4RYjIjDKDeQLps2CvgEnwW2Fb7ielsrG0/7M/N6goI6b3sF/Y22QFQ4xjXODWZ
	 tDxbf3T7Wl4DY0IDsRDqDTN1TlNb1KrmaFp4Do4ksJdWqQJeGiwjwuET8fE0tXJHVza3N
	 J2cokfJGheHk3QeGptgyw2OT0UO8b5Gj1B/Tpz2EmGGSAvLc4f0IfbXIQ1Hy+qUBm9fEt
	 Z81eGRobHlh0W4QrVMeByy8R6F6BiGKaQs3JFfAMl2ldPbJ/gsSfCtJxwXZ8jJlMtEJHX
	 bUaXv4Os6/d+NKq9QJxz9RglofylvKyJR1tT0oevb2S+pKhFzeUa9qlZK1ITBHkk4bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=4cIVlmy0CZ3H71wDhEFaSUf1XH3z0KfLI6NXvMm1Qpg=;
	b=lkJO6Q1cxquiTzSvRjz9LKAeZCoXoc4hPH5kIXrDjA30TEM8nf4qfsuVh6a7WmNEsw0B
	 kX73QT7/ody+VVD24pXvVF2mWfWMHpgwIG9d9ePHYOGUFZjkt97hbDiZcLKJ0NW1EFEP/
	 LkVSJmSuI1crtknDAuEyxSGm/kDaCweQnLmwK2GpLg9wmvySoUVeF3dR5Vxr2JT71vtBw
	 ZhVtZG+1mGajyUw8kyV2glvO7u/29deT93oaZcAqoSNKSYU3lK66GGCuOFS8/T3Bgftbk
	 cWjbTQGJ3iJ5NFKWcrvOLUMuw4CDNVdGMz/mgZEuOGUf1sszKv+qo949pu/NtvwMGxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R5dH4lVO;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59661606A320
	for <dmaengine@vger.kernel.org>; Thu, 17 Dec 2026 05:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59661606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R5dH4lVO
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so176995e87.3
        for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 21:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797486304; x=1798091104; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4cIVlmy0CZ3H71wDhEFaSUf1XH3z0KfLI6NXvMm1Qpg=;
        b=R5dH4lVO7fGPJdI9Yf9iSgmPTS9kcOd8NY/rXE1AahkxJ2LpzwYhtAE42R1M/qdTl2
         p2TZNVjT5GEHpeyDalV4PIt+NsofxoY9pTEVPkc4qd9FG+UrbWoE6u67VACJsmWEKto/
         U7dkbDB9fzfpLmX8v1+aRvN5I3lN/2dTLH7HTBCqzDL+lIfaGN41ajQiouVKcbclYIwD
         VD8NoWSvFIWPZ8DEIfks7HoKVOAMGuoKYuk50Xhxge5HuqIxDZ8TubYjyfM75HJlt6Wk
         cfX22mBDFRfXrH/GFX7I2Wxpwtr9L0RPAlVYfK4hks/YFitxcybRGlWQkJ/whnWvCuIu
         Lh5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486304; x=1798091104;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4cIVlmy0CZ3H71wDhEFaSUf1XH3z0KfLI6NXvMm1Qpg=;
        b=UREH6ZgOWj9mdGeCBA+/Ng30/eOefkdktj6MiNk0U21ss1qPv6lJQOwGenyxUiW+0D
         5ZAB30OnSFbBKeHZzHJtdsHRHaNvXfuTQthQ4ceof+pCs2l7uvL8268pLAlsOiQK4fOB
         pHXRV+RUZ0W0aWKNTVvElLqz8OMLnkqWqUaacMJ1L7PsQo7ZWg+wkabhBsGIBJ71lNU4
         Y083psW0QTRNb8jWuMaHhFRnpCKHYpd+pgAKWF+1x7YSaEoDA8lwsK/HwOFSvmiq3Zq+
         siQtFDEkGNIPrTDdjO8tXKzVW8vRwPJla3divezLRQCjx1ZU/u9Z8ReKkOromy2Z8/ez
         2aZA==
X-Gm-Message-State: AB4q+uF0RqH3qoBmnJcxYV2o4RvaToEAC7cenFZlHyjzhNOTQZOWy9Pe
	32pt8jo5nViRw8Ix/FsYbUI5pSPlNzmW641bc5VLS72PQ0Fi3WnQVZK6
X-Gm-Gg: AZFdTZd84u38Wnw+RoU/1wN0T56wUnMNZUwIjjPk5Y3oIqp9D8SRSUcNjJg97u7MKdK
	KMmKqLH5W228Y3Z5GYRqAwpZoASvdrChhEDnmvCakLauQehUiSDsiuEDk20DMX1d2a6j6sDBGSO
	NHtngY0c4xYHja/mwufhxA36DmeklAC4+lx+ebbMSbSfCp4dQBc/SSozsTCfoZMW4Cogk+WaCaE
	zzB3X52TLb136249BLYJWEJmDB2aWGusJawHEs/UY7hdjDqsa0Sr68Y3je3PwXwRE4tg5KZ4WHb
	v++yisp8GkmQxgSFacjcXZsef/h7EmZ82bSd4+h+ga16B7VmeW+HSQFKkg2JYMICHjVC4xYDqT9
	w/dbljnUfh8/WuhB6AvAfSqlKi+jSsS0XWjS3pLwmeD+tCkGNNukaHp5cLZb81oVNr18NtOTJT9
	LEqgHwe91Irm6ZDt2f0CU1dwKPBdOhokI9sm84pLwDhAB6XvkGmvrU1CMShXG/ILgC3HVoHHIJ/
	5ZDb7HaALqxHa9tvZY3hEgqOwjqO2/ncY6ZjuQpNcvOHpoGbe7Ska7OTTIjoXYBzhWEUcXKfG7A
	fmhhdoHMF+PCvmu8uXsMfd2goYGXEyW0qLJW9Yvr+54FjJlhqhQ7zMAs
X-Received: by 2002:ac2:4569:0:b0:5c1:4e90:27d0 with SMTP id 2adb3069b0e04-5c55b02cfaamr116064e87.66.1797486304262;
        Wed, 16 Dec 2026 21:45:04 -0800 (PST)
Received: from killingmachine ([46.188.59.33])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de4a2dffsm10753011fa.20.2026.12.16.21.45.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:45:03 -0800 (PST)
Date: Thu, 17 Dec 2026 08:45:01 +0300
From: Sergey Matsievskiy <matsievskiysv@gmail.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: dmaengine@vger.kernel.org, lars@metafoo.de, vkoul@kernel.org,
	Frank.Li@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dmaengine: axi-dmac: change IRQ to threaded mode
Message-ID: <ayN23cVHaz-s5TOp@killingmachine>
References: <20261117060124.27914-1-matsievskiysv@gmail.com>
 <ayGkQR1243EnKuq-@lizhi-Precision-Tower-5810>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayGkQR1243EnKuq-@lizhi-Precision-Tower-5810>

> > Additionally, regmap-irqchip requires child devices to handle IRQs in
> > threaded mode.
>
> What's means? this driver have not use use regmap

The general problem I'm trying to solve is the incompatibility of this driver
with some IRQ chip drivers, specifically REGMAP_IRQ-based ones. If a parent IRQ
controller driver uses threaded IRQs, it simply won't work with this
non-threaded IRQ driver and throw EINVAL on request_irq() call.

> Some case need queue new request as soon as possible, not sure other user
> can tolerant, especial work with some peripheral.

Unfortunately, there's no middle ground here. When connected to the threaded IRQ
controller, only the thread_fn() of devm_request_threaded_irq() is getting
called. So, it's either fast queue time or compatibility with threaded IRQ
controller drivers.
