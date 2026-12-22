Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797951203;
	b=C50DsN1FeRrflinyFpG6V5FNGu9WvpmG/8aluCABT0tSAw1JFns4N9kLzr8VqWd7+RLn
	 3HLJ1nGG08Kaq1bMLkwjScD195pSeg5rFNGn/IxDOWRNlmPWdjRRd2Ik7x4yDrg0+amF0
	 oxGWQuzKiH7/jSC4FMMMUc9e96+5bb3gd+XFgc4+X9f3MuPVGv4mbuVQbKAeYvHgxLhna
	 sCMgraI6H5LI0KeEgncOS31VySqvVar0UezwxhhpxxvOCQhnkJpSRigg2U37YlFQM0Syn
	 3TdSEoNR/QiEsu+N7WDbiyD5RhcCgQGv9OYbRULqNMMjCZruGYMErVGLu5EIBImKMzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DjbDBO8EDWoy2QbSqY4yuAcZhU/wY47Q1rrpsd+apMI=;
	b=AJRoQ1fJf97kzoZ1dv7I2nh3WEvEbi+ci/D4bUodvFuZAyGlNnq8Oxg7RudAm+zLhLKM
	 Wa2zAtl/CjL+//x18awkUiW9aY2xmyMgM4St5oKPV87vQb1Akh/xkkJIOfzq9qOR2bXIE
	 ICFcENdy+2xLi+z6slPRevYiTxXnfQK7tjvlQQaoNfWh9EZj3DZv71liUPrccomJTWhsp
	 NtNRV4YTHOudj1oM5lehfNLcGXl6CF6clCIyOz7nzuHvazHFd4HtitfhtAanT4hkPuEM7
	 gIWgL2G4uyFP16AG2K0yxfeD7kaeDuauon6rOu1jJlTw+pSGiz5Jh8hJ6vcUKSqV1xA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PD25Zx8Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA60606A334
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 14:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA60606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PD25Zx8Q
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so514018a91.3
        for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 06:53:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797951202; cv=none;
        d=google.com; s=arc-20260327;
        b=mEeqPvmXa2Vn4p4uxDYqnAEGLdgN2seR+JGJanVDCBvgY3jTXlvcl12mYBzsNW3CO9
         fNbJVoMWqdIfihw3OML8ah8NqmjHYYRjO6ZGYSg4ttbwGkSoy2nLu0qkZWo1XB8Q+TNL
         A61plVx48OrwHqUR6tCDUsbGfq2ylIsCwjsSjlztV4tgzNvquTHTEUTbf7b9P5N3cueu
         twy0A0zIYke9JUxOZRDeDz3mT6jCEWn3+k4GxQ4BQMOOQKKO6gXy3UgooyXiEZkSuN1W
         wUzkIBfyD+ZW2/3F+cyVW+CLsO+l6ZNgO4LepFIg/U7Xf36zvZPEpPmSWbcQ55NKTd7m
         q6Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DjbDBO8EDWoy2QbSqY4yuAcZhU/wY47Q1rrpsd+apMI=;
        fh=gsgqyFpnGgbAAPSw4inOoZ0R2cpoR+v3hkCGbYAaY1o=;
        b=VsVi9aG8twZgzNVU9BzfhG1KK0abU2x6ZFPFK9SC5cv0OGeokZGW3be3J3smDISVsG
         NcYF4zudNYqpyw3f+REfIvGFSymrMGaOu2vMBUSLSIBVk0PooTEkG7G+2OcqHrgV/8x4
         GNCRYmYXZdp0VdomIbL+2OkTQVir7XQQJ3J5lEgunHrxoyzECN7kc/CVpbJUhyGolN7/
         v9043jZZutVrO2dfqPcgtbPkHTp69uPQR03OB1Crfkc/JU7Ebv65XAj2dzUDk24/4xwa
         wGUZqVv0WWPyKiSe+zzUO2vKAgsKhx2BgM2LXqf84o154Ohi6hVncz3ugvT9otMPxYUj
         WVgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951202; x=1798556002; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DjbDBO8EDWoy2QbSqY4yuAcZhU/wY47Q1rrpsd+apMI=;
        b=PD25Zx8QyY5X/bRViIEMIT7eyoZZOAGBmKw3RqjXPhgMM7aRK0ZN7jYwsACnIPCPZ+
         PCbNTSmUcMaFoZufju1Bw4ceLWYwEj1v/vsqaMFbJvRBqaFZqMYb+75GQbpix3LmaQ33
         8ejZvbCFfIIeOAG9t/vuhb+UATupTUY/K45+tkXogrkUOv/MdcgeexAWnKY0FWmG6egj
         /iE+ZeppgzZjzwfw5JqskAbhYVKhqXo0U/qqeMZel77dO4n2NOeUogm46sX8DUxD3EF2
         JLETnEFdcf0YKgA1ZJ+zaU+hPttvrecj8h0yOIchen6xY2DvYVdA7nM0TT2ouqOd/vVh
         dRFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951202; x=1798556002;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DjbDBO8EDWoy2QbSqY4yuAcZhU/wY47Q1rrpsd+apMI=;
        b=Gx9Ytza9SXrMBJC3hBgPnX58lq5PVZZs2xgVKKw3mEVzwS6KL7serjOASoqUzBbewv
         zvod95vWRRycUM65IGb/Y+RUu/rw6EBuS2Dh7MhuLOhUTgZknEdYIu1DfhTVjW+npbc2
         6Bej1xsZaIeHjcfsEaXBmu86qNy3evPDZAkkTIQp1zfhb1TKY+7FEH1yrpIEDDYifZgm
         qrXlChtqIWTqDfhyN0VQMELIh4Xya85TjibG89O9e9HuwTPK1+Npo8dmmep2b3L7ov3B
         o+4op5sSu5HElHoUFF1WUNXYFvg7TOcV3jSsAwuS0Z7THBQ0hrYYrTZRop8pDDaGdHLS
         T2Rg==
X-Forwarded-Encrypted: i=1; AL+hErFE2DyAiuLTej6ezewIXq58G5I2mDuWGyuuxxj4qBOPWjjox/cK8f6e1/tefO04ySDIvFrKdUlGYDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1jVHZQnrjVmPW+Qh1hPsQNtDvqD1/EL3Y2T6esN+LkneNkju5
	NqaUCK3hRJEV3KuhJwQiDk0y8VXNmQduqSA7AXr2HS9X2rV/wm6FxQol4Rb+bRNwW+NvwmeY0LD
	sKOk1X7yBj9dqFCkvJtrSKnl+82diPm0=
X-Gm-Gg: AZFdTZez5It66suR0xfTEHrlGWp66csAJfBlas+45uzv0GtWct8PCxSOH8/ZRKiH3WS
	G+7X5vjkE6ySl0hYtN61d8+lC4iU3Y6p+OhKwiB9t3/CwvVDMg8HV9hAt25t+MA9x4uNctnGrF8
	nveyLER/S6gG7Ghj+t0McIKCRps0TfetjD1o1fL/Ay88wN2b7zHd1N6953jYXh43KW43LyoVyXk
	GfON127l+JTpMBrJbiLd1H9eqHkNHcBtgfipqO0VxO5PqUrbuHF7wH37r9UITKf3DLqj1Ti/Siz
	boIh0d4kmF6K4bh0cljFL5OJSdWewboTjrIti4tT1H2g/Y4rFf5WZZjpnDaYQb/gy+owC2A19P4
	PQYZ9KysxKRbj3YyNCd8U9NWqwZPoPWLNdVp4AeOnMKMxhLPTILhYWjcP+7uRrJTfy5ACpdKRLg
	gUkXZJGzrhq4uP
X-Received: by 2002:a17:90b:394b:b0:3bb:8152:6fa2 with SMTP id
 98e67ed59e1d1-3bbbb44eb5bmr2164989a91.13.1797951202160; Tue, 22 Dec 2026
 06:53:22 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796741955.git.allen.lkml@gmail.com>
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
From: Allen <allen.lkml@gmail.com>
Date: Tue, 22 Dec 2026 07:53:08 -0700
X-Gm-Features: Aa3M54qIlbbLbttinnHFdKi1bBJP3d4DhZVc1a5XrxYh-wpUZS8XH6zNl27KEx4
Message-ID: <CAOMdWSKdm9PMNcDNnY9cBUpd5yhAmO52uTkM+DuzGDz+da+uvA@mail.gmail.com>
Subject: Re: [PATCH v5 00/30] dmaengine: migrate channel tasklets to WQ_BH
To: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>, Arnd Bergmann <arnd@arndb.de>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Bartosz Golaszewski <brgl@bgdev.pl>, 
	Dave Jiang <dave.jiang@intel.com>, Linus Walleij <linusw@kernel.org>, 
	Logan Gunthorpe <logang@deltatee.com>, Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>, 
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Vinod,

> This series moves DMAengine client completion bottom halves from private
> tasklets to a common per-channel API backed by WQ_BH.
>
> The first patch introduces the dmaengine_*_bh() API with a tasklet backend
> and converts virt-dma to it. It also updates every driver that directly
> accesses the removed virt_dma_chan tasklet, keeping the patch buildable on
> its own. This separates the driver-facing API from its implementation
> without changing callback context.
>
> The second patch switches that backend to a dedicated WQ_BH | WQ_PERCPU
> workqueue. WQ_BH keeps callbacks in softirq context, while the common API
> centralizes initialization, scheduling, and synchronization. The
> workqueue helpers remain internal to DMAengine, and dmaengine_kill_bh()
> keeps the semantics of tasklet_kill().
>
> The third patch adds dmaengine_schedule_bh_hi(), the counterpart of
> tasklet_hi_schedule(), for the one converted driver that needs it.
>
> The remaining patches convert driver-owned channel completion tasklets.
> Tasklets used for controller-level processing, recovery, or other
> non-client-callback work are deliberately left alone because the
> appropriate replacement may differ by driver.
>
> As agreed in the RFC discussion, selecting hardirq callback delivery is a
> separate API change and is not part of this series.
>
> Frank asked about DMAengine users outside drivers/dma/ that still
> open-code completion tasklets. Those will be converted in a follow-up
> series once this one has landed, to keep this set from growing further.
>

v6 with the fixes for the review comments here is ready and rebased on
your current next. Since the merge window is open, I plan to post it
after 7.5-rc1. If you would rather have it on the list now for review,
let me know and I will send it right away.

Thanks,
Allen
