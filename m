Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980060;
	b=kKS/wv2mo8lTHkeNpcagmZG2d6f4udKduGbz79iD0RM2aFNpPEXrmo31BkO93ZW27sEg
	 KeWM4xZwnUPVDD4M/mT8e/n59CyCLe7R5jMI8Jk9yjZE/fx87ub0V8l7OFwutamRrLTRL
	 OoQfovL1f0QhqdGgB3fVE+qWo9NGhVqTWo4cUAjLNc5nlkPk70nCM/QP6Cv8KzdvSuFEk
	 XPgviE28AnqIshYnlsJn1DfcrI4NLjlO5G0SXa2EfPdN2lqLYaU5dbQCwoazO19y2IpUg
	 OwZSbTJPmJK5y7gKIk3kFCfKCTrD+8k57ZZP1SIiPzhjeYhSVqcf2v8Eq4ca/4tJxBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZTVIh7vcCxkMsJabPOhmjvdQ0ytyRyWCIwcJD2KoLpU=;
	b=Yl1TxVSJ/ubctVEyveMg59DrQEkLn3j9TSdeQlkl1Aqsy9SDkjhg0ZTfbqtSBoxnk0yv
	 YsKMxsr3PcVmKjsn7OESpArBboZxd1BhpDz1rfbocWfSqu+AOA4h1Vr402Y9zHtgw+aeZ
	 RxU/5jv+9TKHoZt10zb53t/dq2JmTM8z81JcUHB44pjcZKKIKb26GCYh+1+yl06zXNGZ8
	 JX9qS16M9E5RXhFa+GhqtuTZNPZ7WAhaDXcpSuiai9D5ww9UqKcfzneu+zRn/wWMpuAeE
	 StxnbxLbtd8glp5NIDcahMzt+KpKb5DqXbYgcG6sug3uWRDafBCtetn+2+BlsykLP/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlFvIqFg;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91350606A327
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 09:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91350606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlFvIqFg
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso456770a91.2
        for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 01:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980059; x=1797584859; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZTVIh7vcCxkMsJabPOhmjvdQ0ytyRyWCIwcJD2KoLpU=;
        b=WlFvIqFgkbo8g9gflKmb0j3GLe56oE+PKtakZHSLx+DZZRzXlKSGoXsVhGgVO2P96q
         c07uTWtEgJ8V2P3UWvlZh0SWVrSlpNME/ajhTJrfbJlTT0E0pSy9OAJEQVUyDDEmXPDD
         u4zX3yUjy+FKZI5qoWDUspSVcjfL7sQR3x6D8JVHNkXaXu2ucwGb42I45su91iYGorD/
         Y0roC3U1fa16IBOd0ce5als5WGPnh5jf13QFTrcwb6U2fGfE0ZK7yMsB/fnz5hnPvsCm
         F2j/tgjFDPJQeW1jrgx09JFi44LeNxxsiPUbkHONKi91GRDULBh6HitEBA445/oe2S95
         jVbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980059; x=1797584859;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZTVIh7vcCxkMsJabPOhmjvdQ0ytyRyWCIwcJD2KoLpU=;
        b=lEapL5eQJfA+T5TKLrOTcvFfzpg3XhwVdH2+8KLApdg8PlkXDPWHBp+tKZ0rVwHJEP
         3AipZo1nrRnJuE00spHm96irpZOP65WMP+CI1RWEquezocdtzKRaa2xXPBYek2OiCGbh
         sJ+PyeRKayu9Zc9KYBH9Kt8KFXm7r2mwq8lI9VWoM0qzLOyY3+9Gz0i1HUZ8tl8Na8BJ
         TixrLTA6uZBUwkW+PH4K6QCG1jR6KflIMfy9Jw/mJXoFv3koyExaZBBErmC7BSntvVM7
         R9RQ1+IW4KKQxr4ULJ42szVskxR5CQu+W6X/x6CMUQObvGyNsrgCm4wMbKWd2mIWSwL3
         /z1Q==
X-Forwarded-Encrypted: i=1; AL+hErFxvKYzR4xzcjfkFl3vKzBIRdWgkUeQ/PWEu/xBESX4c/kV+qp7VhaeAZqp5ONBU8lg6qEbai7nPUI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEon7ga+FdSefxOnfVjNEBz9jjhMY3Wy1ZdmSg9ffWAkmufVBxl
	MxN/VDCRtY6SB42EeXXDjh6tNWsFfLfcC337BUZhfaMFo+gXOxO2iw8+
X-Gm-Gg: AZFdTZcQVGoP00KK7WCeMu0v2kc3Xh4gtPYimgvQRBCtOiSAXS2NQS7IzRVZtMRzA9Z
	0p1MTptNATA9AJGwbM1l/0wuf44EG/NAEI/Oq4JymXno+3OL2meGhGLZZupGE8bzucjTvVYhgnj
	RnTaJlbk0Cm65DunHzVKM0kyuDsYkVh6NUhTW0AIwLUtRanl7+S0OdtACrFca0QHHm5h5MnlkNv
	FcgaBPiB6BEfpF8q1llSs+ze9twnPK8LiMhRsXOCaFp+a/TQOJschUoBTnjElcfSoYY8aJXQUWP
	1odR65okwf/fA+Y2a79sTpMFqEUKYfLx+RidRQyB08Ih8TW6eKK9au4xdoSZOutydRmjGRf7lFS
	WAUpGoSNBAWc+Gz01P/iG3kYXuSbat/N/Vwpi9WcRyaN/qSVvOkosGHhw0sz/lRBl1sUDYjPDBq
	sElo2rGiAtruJAoTsqlVJNN9014zXQp4zFedIA6/EmeBTzkTURc7alT3Bl00r/hhux25YUcVbtm
	bB9WsDaxuEv+eXO6ykMT/+sRzoNttQdGZH1dzdATBfuUwdRGkZPiO+U1AJhYkP9dpwvyDUt+tUt
	p2rWOgKLIGLB0kCeDUH5unUf0x97YfSlOABWnXV7FPbymioKGx5ySf8y+e3PNaarNddEgtKgoNF
	USdma
X-Received: by 2002:a17:90b:2d07:b0:3b7:e5d3:2f29 with SMTP id 98e67ed59e1d1-3b8ba838391mr1741486a91.58.1796980058819;
        Fri, 11 Dec 2026 01:07:38 -0800 (PST)
Received: from [172.19.1.51] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc40ce49sm1595012a91.3.2026.12.11.01.07.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:07:38 -0800 (PST)
Message-ID: <998b5d01-bede-4f4c-8278-53515a75e2cc@gmail.com>
Date: Fri, 11 Dec 2026 17:07:33 +0800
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
Subject: Re: [PATCH v4 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
To: Markus Elfring <Markus.Elfring@web.de>, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, linux-hardening@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, "Gustavo A. R. Silva"
 <gustavoars@kernel.org>, Jacky Huang <ychuang3@nuvoton.com>,
 Kees Cook <kees@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Shan-Chun Hung <schung@nuvoton.com>, LKML <linux-kernel@vger.kernel.org>
References: <20261210000342.1841100-3-shanchun1218@gmail.com>
 <ec583a98-9e60-43e7-bd30-fbc52d3527fc@web.de>
Content-Language: en-US
From: Shan-Chun Hung <shanchun1218@gmail.com>
In-Reply-To: <ec583a98-9e60-43e7-bd30-fbc52d3527fc@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

Thanks for the review.

On 12/10/2026 5:02 PM, Markus Elfring wrote:
> …
>> +++ b/drivers/dma/ma35d1-pdma.c
>> @@ -0,0 +1,685 @@
> …
>> +static int ma35d1_pdma_probe(struct platform_device *pdev)
>> +{
>> +	int i, ret;
>> +	struct clk *pdma_clk;
>> +	struct reset_control *rst;
>> +	struct device *dev = &pdev->dev;
>> +	struct device_node *node = dev->of_node;
>> +	struct ma35d1_chan *ch;
>> +	struct ma35d1_pdmadev *pdmadev;
>> +	void __iomem *reg_base;
> …
> 
> Would you dare to reduce the scopes for any of these local variables?
I will move "i" and "ch" into the channel init loop in the next version.
> 
> Regards,
> Markus

Regards,
Shan-Chun
