Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796383723;
	b=0FeTBrftPVY/KvVDtiht4m/9j2wi/8npiRu7hvGz315IjeBcgt7cIWlP+g7XGNUrWwLK
	 dtEQ5188qGv1rSJLiFBF1QsjldBegtU4Hmp4pD4VTMsrNapq4fScdZDKziCMiUtrgccUT
	 KpUZzGg4vMUAihlXBbGTSlRlwxcK/9vYluNtYdtDmLDRbB8Qodh1TC/SK8ighmXxJWmHc
	 P+KZsPS/Lyru8JrXdhr6x7EL4Cbc7jVa9g8Hbcv4OAzU08os98CiV2Uqm5nDgCMpzQbiA
	 3ALRbFm72mex7GcqGxrwMX9/ttFpIB64/Rjm6vY5IL2AsqA+8Y3VcrjIHjN+h9xQGuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ALgFqi25Hgz787/zeYRf3a/YzF6pjDSR2HLuw1JvNXE=;
	b=gpl7+mMF6ZhWdDKDzTa8YrPF3VQg2iJUzMuiyzSAiJSuRBeXQf3f031zQD7v4V5AEj2S
	 JUVreF9Yob8IwGFCcZU3hZ4cHaYQ+3pwc8ZYcYr2anMLLPIi1WHALbH52NRqARvEwfSlX
	 4+aSDFI7s+EdzQbdt2ouMJAq/sBDKgr6h0uvT+0FraVk3aaXU8lI7HfuJb1YHAVRHBtUM
	 9VWUBLAKIjAy4tQxXkwrGfviCa5zuWEh2VMT4PZZtzaG8h6NBCaLvf4YG+CRF1rT32pOb
	 BVJXWiM3c1UPjQUg8a6z6K4YBkSstbAQhWeM5ARe6fT35Y/pa9a0DDITk2vrrkXEHKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ICg/BC56";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289F7606A684
	for <dmaengine@vger.kernel.org>; Fri,  4 Dec 2026 11:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 289F7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICg/BC56
Received: by mail-oo2-f6.google.com with SMTP id 006d021491bc7-6ddeba3e85dso177307eaf.0
        for <dmaengine@vger.kernel.org>; Fri, 04 Dec 2026 03:28:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796383722; cv=none;
        d=google.com; s=arc-20260327;
        b=aKhPifg38VsKJ6gT+O8yCXOZ5kFdefZ+9rE7UAaBJP5unePP8x7EEsMRopSuZEZqBu
         7Bu2Gc7/6Rxi05/LQ8x6kxhDapsjhusMvh4Ex5BVdEK2k9YRLgFtX0yhR5ucmuR2ofRL
         uJvN5A9O9nF+QVZ+PvvQsdk+p7ZUDrSKNXSnrV1yKVOCI0XEsmcfiAYm+/ytq1n54eRR
         SBUutt+ViFqWs87eoCiFsXAJ4wz4ysIyaxd+rr30V7KqWIf1F115uZYDdE7HbZEfywTn
         pZLfNCyXN+d6RPYIwryXE8C+zi9Plsy70SIt4P7P8o0JPjv/8Uz2dIdKG1cabfbxOkDJ
         DKCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ALgFqi25Hgz787/zeYRf3a/YzF6pjDSR2HLuw1JvNXE=;
        fh=EO2u//DGf9U7vXTB2SQIo5RUpQVfAC8LpqJL5KaLiM8=;
        b=OEP6JPYMXm5ff1LzMWCkxrm/IT1UfoejpM2+RjVLU3SirDVy9Xv2h7CVtpR0FgGQFB
         GxmMl9Ckgd1VNuMfhmvUOxwPPDxKjkBiTU8BRmUkAoVWI9z207Z66O9jCYoG70NXbQOs
         YyTr8Ax7yetmkd5FFwoM7qtWJDBTehUros2sqtj3dzV52WjjKcLz/kG7OvyPA6I+J4YE
         eDwiOiBrb6WHVvjFxcK7Tud5C1xtPtFrdNUhqxSrGlO5HxfOq6d+KRIHLTKREtiFJjJd
         hSWbYUEoXP8HtCh7KRxKX9RWpXbz8SDhwVYcOcL3YedPK16CNH8PlQE7ntN6qTN2ahOU
         ifeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383722; x=1796988522; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ALgFqi25Hgz787/zeYRf3a/YzF6pjDSR2HLuw1JvNXE=;
        b=ICg/BC56q2mJ2dNaY9kfts99YqWAQJHQDU5x5OiXQpI4WtuoD4QlZ08VyL1th0LCs6
         SqLe1OdR34wPCcsDh3FBKsw6MFskRvakd3k2QUdMI4QE4+87PQKkifsDToJZj9RyLF0f
         0VMdCeM/j6O4WIz2RO9697UkjGGQEIUTE/ljmYb3wZ4hb94UqV8xl03ufLdf8htkUdHD
         cPnqA8PLrabzF2eILwJoi1YoPEbAAkE8kid7/2Lydw1GOs7z5oeHKzNcfcuWkJyT1/ty
         +iacTt4DSoSfmfazK08RY5BGD8kjYxS/p5fy7B5DoX0pUPXNum5cCi6McuNPNaTKzgRE
         zrMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383722; x=1796988522;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ALgFqi25Hgz787/zeYRf3a/YzF6pjDSR2HLuw1JvNXE=;
        b=XL43hHr3f63QuGQKbf35giX2KBRYYeFzBRAOGY9eLCgy/jr1sMUoEG4NUBNsHpqJWA
         Mb2Pw11YXRDBVR9D+St9TeLmqb4gyk59uHiO92H6cZpLjHXUvjjUnSNdrRF9gTsCMfrj
         Jk9yo6iWdEasnQla+TzpUIalDyewWtUy1cpLocaHYR/hJBWTOJtVGeqs2v5eTQ9wasw9
         9KAxwFkKcPaEgMzsgYuYfxyKuUOoGxWf7EThqMna8MhnZrUnNeS1n8AurwKVIDdXNjG1
         eceRiK41tbZJ2Cm6tB8/jIx4latr6tueLbV8b3gPM1dUIWKGqAQKXXXud0/W8IrWi/0+
         jMCQ==
X-Forwarded-Encrypted: i=1; AL+hErE5XioCeS1dWCjdPImqV8VjiRLqjWfV5uxuY12phakI7KD93XLyOz4dOjh2JOxcCVAMsJdEUlMMBMw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9x2fIOFJlcXt7c9YSSW6MMcetxZD2VA5kXg/uV5HN3wvNwA/7
	ey6dkyV60aS0F4yZsAjCK8EaUIX3QWGewlOlSvRabhtTRCM++duZprVEpTTqjHbA5dvyPetesqD
	xRRFoEK0szTSCpVXD2nPIIRFVgp9ITKI=
X-Gm-Gg: AZFdTZea+v9Y9je4ssRpyuQNeT8wchIihY07gDdSOQLLTjayMFoLUvuBvdYZC7fmybC
	AWThfBeSwwtMOx1nJ3IJj8y1N/FqqtfK6/1tAI76jLVFzMWwPPcdxYb7wppyXKvy7K/yWfx/ljg
	7B8U+mzg+vsFg3mhqWKrIKx+qadcHKWEfWLvZk12iw348anj/4/3zdtOowpcfnt0AuGvUfgjwef
	87qOY3DxZ3081giYbQmW5cutrfvhfuknv9FcuSwgIz8FPmmmsJGGkzuQfLGkg+0eitNhKzomvBf
	HI1Dz7WlOyFYY5NdRT6h3qx8X7NyoYv+zw77leiuG6+tK0kpuVTS6FZgSBZX0kKHyqOgJ2Bftdd
	7bvb53ToR/JYt6uA+4422dWno4h+v9vD+zxptPE+Oq+Kx9pCCIrN6MdRxDAZ6YQvZ2fh40mUWFI
	U4LioPNQ/pm3IRQgbDghiNq8icU9ZJpjjjDoO9aE0C4ts44w6Bx9Jt
X-Received: by 2002:a05:6820:1518:b0:716:c04a:4771 with SMTP id
 006d021491bc7-71bf203da86mr1309812eaf.24.1796383722131; Fri, 04 Dec 2026
 03:28:42 -0800 (PST)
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
Date: Fri, 4 Dec 2026 03:28:31 -0800
X-Gm-Features: Aa3M54qByUkK8aVzy65aOgiTj4w54IU5tZ2Q0fSKf4emd4w-yMY7gjZIF8OJqV0
Message-ID: <CAGEkeHfzmbaS8MHt3gc-f2VLnxStYLZwvan_q5onWJCgYVGHVA@mail.gmail.com>
Subject: Re: [PATCH v2] dmaengine: qcom: hidma: avoid world-writable channel
 sysfs files
To: okaya@kernel.org, vkoul@kernel.org
Cc: Frank.Li@kernel.org, andy.shevchenko@gmail.com, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Frank Li <Frank.Li@nxp.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 20, 2026 at 2:37 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> hidma_mgmt_init_sys() creates the per-channel priority and weight
> attributes with S_IRUGO | S_IWUGO, so any local user can write them.
> A write stores the new value and calls hidma_mgmt_setup(), which
> programs it into the channel's QoS register.

Vinod, gentle ping. This has Frank's Reviewed-by, and it still applies
cleanly to dmaengine next. Could this be picked up?

Thanks,
Hungyu
