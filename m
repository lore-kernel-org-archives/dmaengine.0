Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617651;
	b=aQhjCMVjQ6jPP8vzvfLCNXBknCc3RQzTadGAt51azJ/xfJxgCGAbEbyKwagJgR8rvdNF
	 FQkaKUCMKv2My2BTJGqlffoaGYuzIZ+UfHMMEBtPoMp5z4zd2iFPH/xDwmsH180wbtkSz
	 EP/zNheyXpB4p4g/km6q+ISAG7MXj0VZ81j64u0jvF+y2Qm8dbdAYv4bVBuVnb45Yxsa2
	 8V30nVzpTOFRzBxbnrB/S8XAfyDMvlzR7ETfAFS9NxWhFGUZsbB1aJ91t0+fZTNv138M5
	 6czs2ULY3uSnT2CaFltTvxxTP/rJiCwID6MOmNMEU3Ju6dvgcUnaeG4c7qAegbq9iOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=EtpTMYmnhgZZlAhzn/OOkuia8hj10VCnJiyJX5MlM1w=;
	b=Ym1msjbNwHbkYqIfoG26CXTMAd4PswkLkZk3q+NxGnrNiiH/mSW1qDMfmsnsTtbQNsyd
	 HsFJF3A0tNimOooC1IRhzhGqHVcTamTknIpfSVuruko0Xd+X/Y3JeKNyJsdROhFKbZe7R
	 s/Jyi0ZBq0Umr5u3xt0+MOkLPkPn5pQjSSFEdRcbz8+7g5/3MnTYWxT90fth/n/hP3237
	 vHEvytOf/SkjKjWNUSMcmhNaYz+K4ld4RToAJkaytoTUwQrc+G7wW0mtX8s5Io1aKyfLm
	 Q4zRS0Gg2YS8/DMtIugIq0jrqRhXyNAjPE5acG5WPTr5UiYxQhDXWJB7V+d4BDJxREA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=f3AgerLY;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 529B2606A68E
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 18:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 529B2606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=f3AgerLY
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1574733b3a.0
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 10:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797617651; x=1798222451; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EtpTMYmnhgZZlAhzn/OOkuia8hj10VCnJiyJX5MlM1w=;
        b=f3AgerLYybRPxoeRnkAD3DBsXHJuRA2yPPPAa6aK8Ff83AmsHv/27CrJGmp3wsSkTv
         Ul0BFiiEcgTDy6MMVsWjfJbAGBYJ5968kPstQPW/WJrzZTvqwmNp/a2/Vohp4eORmcow
         rN25ly8H6yAB/mOjomUtSuYu9H+b836uzznlOzZnTniDnNBzubzJj/7OBz1IjPzd/RF0
         FTEwm3VE1dT9ZJcgAvb6Miz8dTLmUFWpKQZwPUEq5g+rWx+Dd3LgNddo6RiX95eO+qHV
         AUd9L+RTOw+GdjSgC+zF2/tTBmo1ozeOvpJTXskC1nuWOm3j+yxYDz+T9ut0ZuxLduTY
         Qqxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617651; x=1798222451;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EtpTMYmnhgZZlAhzn/OOkuia8hj10VCnJiyJX5MlM1w=;
        b=nq01uk/mfPvaLGFDIEjfYHxaQXWqiWZrODXcGx0fEQoob0Zh73Lw/ldG/7xILxdLJt
         666flGlKdL6ywfFIy5Zlp05S7wMktvPfok7uniPf5lVbzdyMRae3cB7dtDvqD0V1+e60
         qTQsQCo6G2UDImrb5XNgCRxeNlA5mw/DgUdhKymByn9pNVKKRUfaFqg8dY8B9mvabOxr
         4B9flLXlK/uzZH/Ow+iJ5oNHHVnpQUXy7uXus0r6qkj65gxxyd/3wElSYFBm6vk/w+yn
         53c/MLYOH/VQWPAyC+Hk1fCiGuBKzBfD88NyE2/Z5AK3mHsYP70gz9V/MGJSBt5AGCP4
         2jDA==
X-Gm-Message-State: AB4q+uFMZa2ZxsG12XHdDKoB7MVVatP4gM3fS4TZjS/JUu0vkdeFDqu5
	XukcObvkZRJ3HCGZegSr2s/0phufH+qizwsHthLVB7uKB6iOCnR/UIXWGyeFQl/9yjgFkdLNbBp
	wPnFv
X-Gm-Gg: AZFdTZcnMyWPI+ZcA2HulTPF5RoMaTe5Oh63ZxMb80DTb7pRA1O+eHhrSOGaF1lzdgX
	Ggb352WDYRmkub/HegCZfak5hMvqdDXy6oBZEJGcEu6Er7NGaToeSJCe2Fm16FNc2zstnsV7UJd
	t0QyjRDCBFDJRdRx7ywImlIk9pclij+fpPmBcYJXSvoA9n3sQ9ywk8Sp3vLMZmwznF/0LGYA4Xm
	HxS68XSw64SUxcK1hBRuQQptYcAtL8rL6lM+ZObgmso02wsxS/emMm9GnKkyjHYMZAw5jEU1yHD
	Tx3N5OjLsoOA/ZmqSQT+EtwwbUhxhlhCeOvlND9DUblVuUho0GzZ3SyrT2hvRPorRj7VfZsrKTi
	5p5ILwdCT/IKtQa7MXNIMyvztZiWNSMaiGeFPh3Ets2FeUuadoPd9ot0XZbxy1eTT4fJRIhC5im
	+t64okscYYuZ+VwB50cZF0r6bd3tLBaQUGF951mdy78CAktbQZR+UyhMaIqQjiqDq3+3btwPhWZ
	QhaZesLDK2QHQDr98wCjTuKbHW92Yw/7NAOyVzKGThyH8vAabqvKa+AtWwj8S1vr+I3HwH656nP
	1VYc8P8s/H0acBMlwjb125qkWLIrwO1LL4TUlfZi4zsbqsA=
X-Received: by 2002:a17:90b:4c52:b0:3b5:3606:510d with SMTP id 98e67ed59e1d1-3b96fad0f3bmr5267690a91.4.1797617650646;
        Fri, 18 Dec 2026 10:14:10 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b9a691f610sm612083a91.0.2026.12.18.10.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:14:10 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org,
 Sai Sree Kartheek Adivi <s-adivi@ti.com>
Subject: Re: [PATCH v3] dmaengine: ti: k3-udma-v2: wait for channel teardown
 on suspend
In-Reply-To: <sashiko-outbox-278307@kernel.org>
References: <20261218-k3-udma-v2-suspend-teardown-v3-1-a3d50dc98c51@baylibre.com>
 <sashiko-outbox-278307@kernel.org>
Date: Fri, 18 Dec 2026 10:14:08 -0800
Message-ID: <7h7bh6jw27.fsf@baylibre.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

sashiko-bot@kernel.org writes:

> Can device_free_chan_resources() start a second, unwaited teardown if the
> channel refuses to stop during udma_synchronize()?
>
> udma_synchronize() calls uc->ud->reset_chan(uc, false), which unconditionally
> sets uc->state to UDMA_CHAN_IS_IDLE even if UDMA_CHAN_RT_CTL_EN remains set
> in hardware, and udma_reset_rings() clears uc->terminated_desc.
>
> When udma_free_chan_resources() then calls udma_terminate_all(),
> udma_is_chan_running(uc) is still true while uc->state is no longer
> UDMA_CHAN_IS_TERMINATING, so uc->ud->stop(uc) runs again.

reset_chan(uc, false) writes 0 to CHAN_RT_CTL, and udma_is_chan_running()
only checks the EN bit there, so the channel can only still look running
if the hardware ignored that write. udma_synchronize() already reports
that case ("refused to stop!"), and the channel is broken however suspend
handles it.

This is the same path every client takes with dmaengine_terminate_sync()
followed by releasing the channel, and the check added in this patch
doesn't change it, since the state is IDLE there. So I don't plan to
change anything for this one.

Kevin
