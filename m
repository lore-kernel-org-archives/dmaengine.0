Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.203
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593178;
	b=qYYE5xRiH5xaeHX2FdY+hNhTSPlAqlROaY9wblKRXezuTXHGbXMSWHs3ETZgGnRL94SA
	 VrJswx7vljZdRoIu5VRx7NmX8d3hjTcpXd9wXVi6LhbTjHU80KtGPx9tJD/84nc3qfhyz
	 tk8QgS6TPkWJUXq4rqT5v92JjY6Gb23+a0StXeqgJLZsnJqJ/v+Co0o7IXyHG0tqbj7HL
	 gJU38ay//dr8MY8yll793vAR16ZoCKVgxIzZUYzHctOHPrOuo5c/UaahKqz3rdP8HIPXy
	 6TbRChn5x0o2Hma9Oeth0ponY3lX8hbTK2PMLDv8+1utjPLinr2CDW2fKe9soT6tQ7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GJxuWYyGely77uClLML4V8Zves7Poc4V5b/RREKpmEo=;
	b=eEiGxkw6wvvGC65GgeDuWIEKfQV7JBa14h5ynhuYfQ+8I+wwrCaAFCfit97HzCYVZB3/
	 NTnEmq3scn/cKuRGO9lqp7h5r3FJWV+s/ZOdNLZynL3h3EtnDoR5pC1sjkZcHmzJxHd1+
	 +z27AqnwIjIP7FM3EpDWnzo8hjtzGwIda0rRURbbP9yKNFof7VAQARar2wKG7KdihMPqE
	 Dr1TTPa0XmBdMJHrsmclUtyDa7iMSt7jA+uNUcmnk2UWpE3VvuWQeWRkTAjoK4BI2Mi1z
	 FU9Pq0gZZkH70k6sU5s6qQUYpkAB2UJgFKYtXdwPlnnGHoXIzRaiAriqioE/amP2HMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FoNHeAiF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBB2606A32E
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 11:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FBB2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FoNHeAiF
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-580350eb90aso760157b6e.1
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 03:26:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797593177; cv=none;
        d=google.com; s=arc-20260327;
        b=THC72XT9Bk50ng8+AWxVMLX9z0eOCPF7X/LrqMb5PUK/+a9da2e/SW4rIRomYx+yaY
         5/WuiU3g7S9KcTa1Oql3SN1fUa51c3nZ1cPFV1GWUBnVHowimLNVXoErkywKlE50q5Ld
         nrrp+PlKQKQSegEo7yHajYMscWa/W/P1jqmmfpvQ4ShBMhjfLnzcOBS0Vxij/6X42MXK
         y6NFEEkJsuWhwobhk7ckHvhjcMBkD3buHCoBpxKlTNSGOGP5GJ7os3mZohKkD/utzHtU
         2LAAoGFbcRNh7d2toSVBMuA8kDomRcALpJZV15mGoVKpX7n2XOUcfrN2RTaJxMlUF61g
         yj+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GJxuWYyGely77uClLML4V8Zves7Poc4V5b/RREKpmEo=;
        fh=V533xQKeEKQ4DGlrSThl7saVodepHkFxTHEg89rST/E=;
        b=C28VDauujT6aQzZ0+R5cz9+KrGFGPTsUkgWUj05vd3AVNmX2VdPvDQtXRFPueZuHy1
         4K+6V5CTcFn+GSLveMsC+eVDFHB6MsCltcyxcrfFf0hLKnOh7kdUmvIDIFdgTnE54NVO
         LoU9TbO7mnMwK+pB00WnTEbN/JtjWDLC0oROv4zuaIQrLXxZrX+wdStnR09iFmIRwoDA
         2mP3brm7xYoDqkx0Kf4u6qOvVgCmebM2+KI5jaLyyzuXcPCU6OnkHiIN2fLK3HtuNlHM
         zvw++RsocQYjtfwPotcgRjGvmjpr0ixY4HMAKCAFccnzjP3J8W9pJJwEZ0jgP4fMBEz3
         2UKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797593177; x=1798197977; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GJxuWYyGely77uClLML4V8Zves7Poc4V5b/RREKpmEo=;
        b=FoNHeAiFNMhL0kak2ja/2kktffSZjE3+sbCOtMIicXas/5Kn8bCzasRMHMsV4vRowz
         Xdmr+awpB/jzspK/5hziSdfcxKUx6xTJ1EMEE7CgOmJrBcZuDpXTvzPT5xkS0YnYULyq
         uVXG6b8vD7M8VXud9eJy39XColZEZSmLfiECzinHYXUpS/ouLRrcAQt2vQjAje1uWXvn
         LVYsXeX1nYkF7c91uWvs8BDhDiaV4gUbxf+vXX5sNGej9cmPw2TdEflmh9hMO1UEeaBL
         zCytCCieQR4qjtn6vhaZqC4j5ExwrzI05F3mzVSzbhAtIKeDJsdsUaYTQkq+5uusmwzu
         OpdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593177; x=1798197977;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GJxuWYyGely77uClLML4V8Zves7Poc4V5b/RREKpmEo=;
        b=pFn7342n0Cn7A7H84JdIpeIgs+YyAFk9FAhKEwQdh9IdZspYHttNLPF7qIbZXFL9Bv
         k+MDxdWWFtOKloBJBdkhUCYnlnwD1geFBC++opO5a5EUt4QjA0b0ITcwHGZPK5YMd8bO
         4fJEMMcI5laEDNFsnZs9S8inu3FuCWwtvqPxwlSfC/jLVApqrsHBh18xhAHhCrdrJ97t
         wfSDA4N1oyzMXXTMn9zFk+Aeu+4Z5G+o1NF3oOemxhB31RWsDNWlO4xuJ3E/X4AS8g3T
         G35RaELX2ohTaSYCl7yMSE/PL34RVVzYUdbUm32VhkIYkVHS2bAwKsiUdB2+xlxknnUD
         mF0A==
X-Forwarded-Encrypted: i=1; AL+hErFtjhzTFBESn8OJ93bt1iYQaY/OZWXAQCSb2nzGpG1wS5Naud1ncgBdcgNzbRk0k/S5OJWJB9H4yUI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeeUp+JTMBjoD1Tbdu/rZBxFTNuYSieXsClyPIvBUeMvwVtL8U
	jLu6E3dwh8WE6ZRPKXHTHr7xuq0N+4PckzGAcLLnPEU2Yd7StL90ow3WGVGpYfOtydN/DL/e6Vf
	2+i0ctmg/5ZjYiRhfwssHGXpNgJov04Y=
X-Gm-Gg: AZFdTZdn08ercB1n3jYpcrnBW12kfQXRWes/W8KddQbkEktzA315Ugm2Kjm9wip7CF8
	KKQwkLuWRoqLoQ5ka/p0HVprHwOVHYnv1DR1/9vk6vVAkkjyl54x6+WMVm8gQprUetf6RtrqFOm
	N+iQrLMER+vlzU8w9n3CTgO+jx6QL5+oLHYxpUobBbUeVq0kRQzxQohsluJZf3CDo4k0nJOMbI2
	AMZyXDJ4i4obCS2OZq9kOMwEQAjMZduxww9PoJ4FKVvgfvl1kn2CjWmqTyu+8Vy6UZ8p3QP/RpQ
	SRZ+9A5kq4yFp2GUbJ4SrYA2xATr4609ZmLKaPylxvr+ebrAKluDU716l94FqO4rYRQVLuiCrDG
	7twqHXeDU+q2TnaEuCgv9/x60vwgT1ssY8d/l3pmYEgqDUx43ukTP2GAa6WulgO2rVqyR8s+Pat
	HAjhYObKWFmdJICoxYW5xTHpsrbUuBWJ6TsTW71LPhuk0WqXtlcSsrK3uBsQWZ8mPmbkBGJfEl
X-Received: by 2002:a05:6808:2388:b0:53b:87e5:8c95 with SMTP id
 5614622812f47-583c05caf74mr1356640b6e.37.1797593177294; Fri, 18 Dec 2026
 03:26:17 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120103753.56194-1-dennylin0707@gmail.com>
In-Reply-To: <20261120103753.56194-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 18 Dec 2026 03:26:06 -0800
X-Gm-Features: Aa3M54qnNCDzzyD9H8Yi_eurV05N-dCthFAWzw60Nh16sIi52o1JDev8j2d5iTs
Message-ID: <CAGEkeHcrskQrb9hcZdggMoWBTwz0sXnN+i8ScnAVtUN2qLDXfw@mail.gmail.com>
Subject: Re: [PATCH v2] dmaengine: qcom: hidma: avoid world-writable channel
 sysfs files
To: okaya@kernel.org, vkoul@kernel.org
Cc: Frank.Li@kernel.org, andy.shevchenko@gmail.com, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Frank Li <Frank.Li@nxp.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 20, 2026 at 2:38 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> hidma_mgmt_init_sys() creates the per-channel priority and weight
> attributes with S_IRUGO | S_IWUGO, so any local user can write them.
> A write stores the new value and calls hidma_mgmt_setup(), which
> programs it into the channel's QoS register.

Vinod, gentle ping. This has Frank's Reviewed-by, and it still applies
to next-20261217.

Could this be picked up?

Thanks,
Hungyu
