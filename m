Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891406;
	b=IzpXQ41cyLsOHWlrvhG7y9fEak2AV+N6ZwKN/2SF2lgz5sh+dp59zEPVsSrTV+W1iEqa
	 v4PCfezc4Cxs0tbLI59V95BWXfk8SQ4msRKomruBQhLRrLh5nIKOUHmw9vj/nSJs6ZeUq
	 Uk0AtfIuQhDGu99WxrGBhcZVKirUmPBcS5L9ucrVByg03Th+AY4gBJdEq8BfF0NN1RhUg
	 iEHBM5Dd30ykkr7CQR+Hi5cyXDoIyhQEL/dHG7Y8RVYayD//UwaQXN9q0441GRorTFqNG
	 RLXhUjpuBtSeueojoghSKS0VDe83TCZK6jYpx5qpFX4ojD70RV3saw+saC1UOHfB8rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bQXK1zU/FLJtWr9GQt73Sl3FAHIIZTDu/iYXOUFuJcw=;
	b=TL8goW55CpKNlw1FpeOPvPkyN4dlI+j3veJHRUFyO569/HbN/gXu7dR0Pf1pFj8SwIiz
	 4wSYzaNeeRIMTR2IlEUngCkrFC07aKPYqqBytTOFUnioJyk5DyiD1XRMDT5OjbQShUP+X
	 aj+6ZoVAGqF0bUjKfq6ozd8FRnT1naYWK4F1wQS1UiedUwIFp1q6l/PIOTD/9+KQ/9umE
	 vWXXlWmMnU1x9eEhpNVABKVGK74oiU/hek299kcsP7YYmqY7jDnAH/yYKXF0t4uYYHNLc
	 Wec/Csor82pFvJdNb0HcCbJTUIRRLciqCZfXrGFeQ1lKPrPssGfrNHDsRe0ZiZ35W0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=D1CWLK8t;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B68606A32D
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 08:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43B68606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=D1CWLK8t
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1014442f8f.1
        for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 00:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796891403; x=1797496203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQXK1zU/FLJtWr9GQt73Sl3FAHIIZTDu/iYXOUFuJcw=;
        b=D1CWLK8tmBupj9g+5RyG1OvbvSGFThRzstVZE39hEaOka1cEinPk29YZXVXqbTo/ZE
         0+/XUzbYxab3cMAamoic+PqRf17bFm0dCfWjqp4nVUbc6rX/LLM+YRjm1bQj9n3ve8gU
         SBg7vBEpEot1FYFlenTuEXyy0mzxy1ToNseZnJ+Z3REj/AJWRloVJ/zz4i0XN1HFR8A2
         Z5l6gy4SZWr37S/u2tEblV7BAD0QptIRajuSdrelw359w9YnOu1sXkXF8Bq7SaFF7Sr1
         /hWgNxvsIL7a2w2oHcsaH1tZNgso9E3rhfkLYsAiGpt7hNMGsRjXj0hZQiS1G4XwuRUM
         uAWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891403; x=1797496203;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bQXK1zU/FLJtWr9GQt73Sl3FAHIIZTDu/iYXOUFuJcw=;
        b=hCP/DZ/jwHViMkXCZ9m9o7vrnrz83jEPsZdsbl0HRJp73i8otvsvZygsy5Uz3YGD1a
         BU8vX8Usw6at2gg2UoZa70Zo15BFicv7xkf9nqJM5C8d+cW6vVBKIMtsihr9I/Fcn/9P
         chHpdYbGdcPbu2qFjZcWghQRsWtIXJ+Jg3I3tDUNmXqcEKv05LVFP5gSVugh21YyMdwR
         IBCoZ28QmHdfXxqV2rL5+Q2epfTcWTcnnhw4iAbO/bh6n8wqm03HgAKnRrsJ4jzOsp2/
         xR6NOpZg1//dkOE6NME5b4xuKWcwnpxSVRIMFcarwzHHw6CI1T7Q1DLQIa6P5pjnPxYW
         H7dg==
X-Gm-Message-State: AB4q+uGPAL9OauQDF7Z/rArQ9ixa+wfPmjAAEroeOghjnrOwR6HBVGgJ
	05abQG4PPw+o88rb17JMBkIJibHq+HTWcQ1gR27uSweIoRSBQCuhUrhTJfY3iFYEL0s=
X-Gm-Gg: AZFdTZdt5kxkYTAGWE8/OrwrPdkv5JVjK1pu2NDt9bIlHZ1u31fY/SSDL158vRI8Se1
	zKptan5k+fyVrIgRNeOQ5U8F8J52N6YibY/gnRb2Yg3iYOlK4tngBlv03UqQN5EslhwnWGlBty5
	NX8o0jgd7Xg8olZtncocFD15l4I80cC2HRg+HHB4DAPupIsBMUduZnJkRizUB0K8JUb4zHzL4Pm
	TTxnmEr2Kk2os3tyR9WXb/vcNhdmEH5Vlc0HMbG+NBm0FImxOLzSKzal9kxWOPMAZqrIUEe1iYN
	wzrzuLakZJs0EP7KyGOKL1oHMhVMM0dLSnP78DYxdG3Gfs/VDWGcx0qXIrKclijJVx7g1Tfhlyl
	ksaVO209OfCV0K6R7PjdW+DwNXpVqn46GWsihGYntilsPTDUCAjcw7UUjMPx5xnN3uq52KBkg4Q
	gvWgjwR6poOLvG5KN64+yQVxhCAIEKe1wveT3gr3DBkNOLW2lrZAzHxDQg9NN+MGJ1L/rp5otI7
	mUWgvfXvczOHGfnN/GYr8nJLSxAYhLJoUXoyZRBJN5fraBXPuU52r7JaxqNlY1FNgVz5OQyhy67
	lyxdeGOby/lpEt/GDZuu3Uk0N/lzpa7e2kV3FLKOQTkx2LOWYgasTXmrN8bh4oZ78N1Qowi2CdR
	01Igy0iv038M9OEXK9yrOOG/1obyvPz1Jx2k6lr0qlqUiEamlCQjfkRM=
X-Received: by 2002:adf:e008:0:20b0:4a7:a7d2:eb45 with SMTP id ffacd0b85a97d-4e04cf72869mr6533906f8f.44.1796891402178;
        Thu, 10 Dec 2026 00:30:02 -0800 (PST)
Received: from ?IPV6:2a02:842a:9e22:101:46df:f92:fbe9:3a2? (2a02-842a-9e22-0101-46df-0f92-fbe9-03a2.rev.sfr.net. [2a02:842a:9e22:101:46df:f92:fbe9:3a2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm3864025f8f.24.2026.12.10.00.30.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:30:01 -0800 (PST)
Message-ID: <9f41ac88-96b5-45fd-8e79-1831d8fcaad9@baylibre.com>
Date: Thu, 10 Dec 2026 09:30:00 +0100
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] dmaengine: ti: cppi41: Fix suspend/resume issues
To: "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
 Tony Lindgren <tony@atomide.com>, Daniel Mack <zonque@gmail.com>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org,
 "Mendez, Judith" <jm@ti.com>, "Francis, Sebin" <sebin.francis@ti.com>,
 stable@vger.kernel.org
References: <20261103-v7-3-topic-am335lpm-cppi41-v1-0-d7213446c5f5@baylibre.com>
Content-Language: en-US
From: Julien Panis <jpanis@baylibre.com>
In-Reply-To: <20261103-v7-3-topic-am335lpm-cppi41-v1-0-d7213446c5f5@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/3/26 20:37, Markus Schneider-Pargmann (TI) wrote:
> Hi,
>
> there are some issues with cppi41 regarding suspend/resume. This series
> fixes suspend/resume when the device is currently runtime suspended. It
> also fixes an incomplete restore of QMGR_MEMCTRL during resume. To make
> the restore on resume more reliable the last patch unifies the register
> writes for init and resume.
>
> I tested this series with am335x-evm
>
> Best,
> Markus
>
> Signed-off-by: Markus Schneider-Pargmann (TI) <msp@baylibre.com>
> ---
> Markus Schneider-Pargmann (TI) (4):
>        dmaengine: ti: cppi41: Use td_queue to restore DMA_TDFDQ
>        dmaengine: ti: cppi41: Fix register access in suspend_late
>        dmaengine: ti: cppi41: Restore QMGR_MEMCTRL in resume
>        dmaengine: ti: cppi41: Share register setup with resume
>
>   drivers/dma/ti/cppi41.c | 74 ++++++++++++++++++++++++++++---------------------
>   1 file changed, 43 insertions(+), 31 deletions(-)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261030-v7-3-topic-am335lpm-cppi41-b180a2d62987
>
> Best regards,
> --
> Markus Schneider-Pargmann (TI) <msp@baylibre.com>

Hello all,
Will you (maintainers) have any chance to look at it over the next weeks ?
Julien

