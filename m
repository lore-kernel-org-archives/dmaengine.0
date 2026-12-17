Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533057;
	b=itYVxFB3Cp7oEJAm2pNuo7uNiLKgyiiqlR0vqwU+GMSAV1AQEhu3G4+Kggb5YtCnA0Zu
	 vjPbhBZXZOQFzTt5SIIJG7wV3V08eedbOEqZlYbJX6QbChHL1v+jTgej+voqs9HA1ljiQ
	 eN97qiByu98rtPBAnUOP0uYhXyUDdamz6lMFP8sRmGRoXDPnCoIvFwbm35m5zebubfgsh
	 CO6MSLzkNU3nvA9tokIivvDrLQb0obM2ccodS7e75eXZftRBvgaNm0dsQiQoMxZ9FaHXF
	 aVES9CKI8m94C9Y/vvJ8Yi5cqeAfCzHxyh4nlLDmYaM17+E+OPy9EJNEdBy2jW+gEdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=2xF79DCyQRjGeEWedjxQEkpFiIyNcnGKX8AX9D34mvM=;
	b=rkHwExxX5l5zyCw3J7VYWLdDtkzOwmDm/qGIm/3tvjeVvwHX7XGDOiV6GrbjqG8FbBwP
	 2XhwkrrKK5OLVJWqvM4nzCG5kjSui9UyvWKVnlDJP2ULZxvX6OIEvjcu1JmWhR5QIlAqY
	 1sOpyqj51Sx1PusPn2nvSU1ntjxJ9pxRhUKbvYIOb+uWn96NnO89RaWbUqXR1UuwXD688
	 HWQ4rdbxeISLezjxRvHA7NbuawzIFqK6mTenIlf/1UQyd/B2KhCdeolmzuD1+Rr7nqzUB
	 wNgFvfbd1K1xlq3CZ2xZJT91jOxbZyU2n/QO5bO2m4nnmeS+e7vt+lb4bylfnEuIFqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w+rsHLMi;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C0C606A323
	for <dmaengine@vger.kernel.org>; Thu, 17 Dec 2026 18:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6C0C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w+rsHLMi
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ec72108a00so610354f8f.2
        for <dmaengine@vger.kernel.org>; Thu, 17 Dec 2026 10:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533055; x=1798137855; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2xF79DCyQRjGeEWedjxQEkpFiIyNcnGKX8AX9D34mvM=;
        b=w+rsHLMiKmN8Z6ryULSC/t6uRCWwxxaHnTTDsw7I1j5oLE/lhRAaIK07lgeYQfZzcf
         KJuIO4UygE9m2jccaMPfjbhlr0UDJRyVsnvs5jGFyDn2lntCV1Aet6ilCC4tehgUERHl
         dWyeMs19o4Jr2WSIZ/pt54+6FnGCvmum/vK+NSlmIF8E4B4cULlp7Kbf2scFneZDRGLI
         kPKNdCcvd+uPr762p1wejAJqIZAaZmw/gHVrzAxBLGQ6+MPorhy/FZAOw4tReJxJl+Hz
         z16k4M7N9Jz7Iw2R08wi6I6cPJ/RoGYKbHyfAUMxLoY/nDX1kl390XwA8ucdAPHYtLLM
         PZ1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533055; x=1798137855;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2xF79DCyQRjGeEWedjxQEkpFiIyNcnGKX8AX9D34mvM=;
        b=nAb5aT7oPHW5178cXebQaXPxPUwaOZ24P28WFwvN6OKLaOznDCY3nViJ43CD55qp/l
         pHhGvaIKFiF415eHrucH+TlD0Nblu01BopObsbUpMkzc04keHvVJGJE9mTEBpzh0zQ3N
         Ahk+XVrKCss83e6q9gGCd3TU480QG2SSAsMbhd/o/J9l8SwGR1uxD4yJ6JHLWXiRS3bC
         qOs9DJGc1vKr9RB5RpyN/gMplL5kHVTF9Jl1/H1KOeAIIkXxCfG2uYF2f8Fm4N97ksSU
         cXmoLIgWepSyFmo28l+Lzw3pi10cLL+dpXe/g0IjMVz4FcfFjhp/TxxjK6jXtXZLfmUk
         KvKw==
X-Gm-Message-State: AB4q+uHsUH2qMPx8utkfJHVbxkZhq6IsfKMTxuvGP9IV2zc3k+HkPMKZ
	dp2KaNfn9UU6DTrvDQdWOjgyZ4hjNR8QH9R1YkVeAfUqpcrBn8Jsj+dI6TtB+w88
X-Gm-Gg: AZFdTZdzfy+1Hr1njSWQ3fHjuTUFTNJEULJ6BNtr1I94JAQ+cXddq9kkdu9/ldELHOR
	UL0wU8I8QlrgrOgyIWQo0sx7bHHV3MJsoEjztfmlrNlbHHtaXasADCEOqe9lDTPh1uE+toS/eVI
	QZyCS11/6uwk4QUfoLvqIhUyNusuDcp/9FR146ZauCvIGld2Pki2UJmNetccfWPTwxeT3W/4x5t
	zmUmJ5Drq0sEqzU8+PhC5Nu6c7w++JR1f/v0gAExGLR8trdcW0Xhta/Yn6G/UudunywD4GMwsPq
	Nn4kq6LZATK97Nu33l/CY5L8/9jI7FpexpJdwg1gB41deXAAUOlPueGsrsjnsuD0H+xbI32NdOh
	n88CS2y/dLtAcwhaCMdxl+p9J1Qq2wDCEhhZp1j+VrknQN7uWzJ6oYceVJtThOm27B81fvKhuUL
	3Z8JX4wHVILBtNDLrzVBI/Uxg2nkAFO+GR6tD7uBFAW57sLn977ZEJK2q/a9dOKbK8AfkJhryUC
	cNcTh45ox4si4p1EgLIj2ak7DpnalmM+e/KfVw+utudmf6e+Y5OPj+Z5zC1SlS4tRFZMihQCggY
	qakp1TlCVlDcWtbJfFeIr7aQe0Q9pdwvY388l8QcpIM6eXE8gj1MH4Xc
X-Received: by 2002:a05:600c:83c8:b0:4bd:83a7:2ff4 with SMTP id 5b1f17b1804b1-4bd9e0efe8emr47963175e9.11.1797533054958;
        Thu, 17 Dec 2026 10:44:14 -0800 (PST)
Received: from killingmachine ([46.188.59.33])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2898sm225740405e9.12.2026.12.17.10.44.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:44:14 -0800 (PST)
Date: Thu, 17 Dec 2026 21:44:12 +0300
From: Sergey Matsievskiy <matsievskiysv@gmail.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: dmaengine@vger.kernel.org, lars@metafoo.de, vkoul@kernel.org,
	Frank.Li@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dmaengine: axi-dmac: change IRQ to threaded mode
Message-ID: <ayQtfAWlMMCUogTv@killingmachine>
References: <20261117060124.27914-1-matsievskiysv@gmail.com>
 <ayGkQR1243EnKuq-@lizhi-Precision-Tower-5810>
 <ayN23cVHaz-s5TOp@killingmachine>
 <ayQZM6fF9GuBWCom@SMW015318>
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
In-Reply-To: <ayQZM6fF9GuBWCom@SMW015318>

> > > Some case need queue new request as soon as possible, not sure other user
> > > can tolerant, especial work with some peripheral.

Additionally, for time critical applications, IP would most probably be
configured with HW SG support, eliminating the need for fast queue times.
