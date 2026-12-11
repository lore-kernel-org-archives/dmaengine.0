Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949364;
	b=5lnLmf2ZXQ2G9B+nejB85L808zxZm3hfhYXyo05ZZx9LHOxqCdfWX4EI3Y4QP/gE3uHI
	 DRJ7AkVRdAurN66O5+OVXrLfefJAgowF89QS/I1HhOTkBvgmpfoc6xFrI9r4DJUAht9Yi
	 SoV+aYNMf9h5kn6CYoeWjAFc2K4tRjyxhFzmDz8KJbO08ivFqOFR61OX9+az1B7n6GKaA
	 ybmY+ymGZrN5++n7UfQWJrfJv5I/T6HVfkU5jOlTnWDq75uQbSMj0VgBiMUinmEctG6IZ
	 thXJZC7svymFliguOOvXmSRhgjj5z8Agy834lx9JB/Ks7KCE+RIAX6lR7ax9lMrdt7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VBja5nAdqvuSBgNfJ/wco/lv56BmQLegVoujRJPKhBU=;
	b=tHZDRGIevAEEBdurmIa3If3b2mnLWasQlJHay5iWaTyK2TKGvyRe8mz9VWJVZXY83Qnw
	 gRTF1SmvcgofecxiXyOeK84ZAA6trfcySFWESk8Q1BXzKFVFA4I/MH2+csAZ3H0S5on30
	 oKEr2WCn2Pw+3Z2aO3YigkSIpQeIVDkLJohuNGpdwvtXr6pI+I3073gXJyg7fmBnd1xTY
	 D9OzPBgeWk90U6QLwNYzzjK4lcUWSsjpP8H6EFyM1aXqybcBNSBW6XX96jjO5Curqo2ig
	 8j5ocJWBpdYBTZiGwA2QP9tarq2VSK8wjtxU4Y3lWVjJdISnBNtFUB7xGfGal3qwm5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5O1DZNf;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13CF606A327
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 00:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F13CF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5O1DZNf
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0481b35c9so717585ad.0
        for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 16:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796949363; x=1797554163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VBja5nAdqvuSBgNfJ/wco/lv56BmQLegVoujRJPKhBU=;
        b=L5O1DZNfnOZM6MMlGDX1dlQ0CwDN22lmfy2XFOibIGpF0DophneIBjiqyzYGdro5TZ
         UtTPyyufZqkDOO7uQ+7KSMOTh7wJUMmevXL7r1bKWv9eCStoEiPfW4M6bl6VNk7Hjmqf
         1AGzJhqGe6bcUkCSDwIREgU8ZnNWuikZm3KPYpwPtVjOHaoGNy5ggegxilsMSTo9HB8x
         AXIZvKISEz3vuBpYaeEE67ZFni491VKzaHJV7O5s861v9bMU03TYc7Akj0tVEYWb0XJr
         L9NxL9QjLvRZ6X+s7a4IHshuby598povsaABWBcpBskbY6gPlk//wZsyadEy+85pDL5M
         Z2KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949363; x=1797554163;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VBja5nAdqvuSBgNfJ/wco/lv56BmQLegVoujRJPKhBU=;
        b=DRXrnDnGRkJ+w3UFiw5xEIv27tFt/d/uU9aJHL9uMHAZu2vDe+TGAcOq7qtqMvqPo6
         7nk8yIm+sK01Tr6XEFDDvWVY4qd2FyVsN16gsVjZboJVv15x6GpfPNxvnPC4nkT++GQX
         GtAlsWr4ezH3R4oBVQVj+eeLFoCtXlP81LfTHq6Yh61UKLRtahygJxFmDk9HAB3f72N/
         kVHx95YmkjIsOG/uLfeKyMfX05zVlmFPqzrgBnNwIgfZGScs53c7XRao9iFN7+pSEgpL
         s2FndvzHzrjTNvqIiuRCEgGxcmW+l63+MOhoU7D1lGGaip/G0TvI8zVyMi+UAKGzx1ZT
         uPMA==
X-Forwarded-Encrypted: i=1; AL+hErEQX8Y2ij4YTgBMtfhZzF/XHD7Ar1rBWLdk0le90V/KaudVtK6n9xbpPApXwMzuHZH37a8NQ0Hlqfk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlp/sBAm6byh0YJ3y4H0T9lCVJcFzCLOY3cN83T6xq+pr9SBq0
	mMNTgIv7hGFJKmDL9NSfjEB4HIbW+KYjGF169AZ9T+E8nQWxvkD1Aonr
X-Gm-Gg: AZFdTZe7RDRN6qMW0wODU5Pc+1c1W3XoBDn9aAPMWf43Frot2ZN1RmkiZv7VIZkd07O
	RUMLbf8C3BCm1ZcSkLzp/1KaUA9AXGSDDJL1YG/ajhpK3gs2/p6A9yiwdqu/QR/zYWYFTM80tsv
	LgPiGY9qBRDGimqOQGZ/ri7FTDvNLeER3uZzPSQ2LNWcHMiq84oumKp6SOcXrPtmaWVOTTQtLoj
	dZAVefTSnVQVx0Ny73RylR90VNjvkxogXDvfYDm3KItmvujsDvVFOnCcTJgf9EW9P3nBw1jTr1A
	9DdoQq7tqQF8ydlh4mSBCD0X4GuTs7tl5GIOSHZCFw4jinedXNQcZGe8cYRSYQzPKjtoqVZCw0W
	OlIeDVLnOKmOQvX+1RpD7P+Y3Ft9JO6aNzvJAEDbadQK/hbsK4oExjMuasESi8/tFqcFLe1GEQN
	JM9w6qet1RUlCJlk0nG8NV+bSZ/yqrlPPxh1lKsxlkuocpzyI9Nln89bBvuXuuPhsF/0Igz2NmD
	Ab0UU64mqx9x9BxCk5oVlN1CKEUaHEFV3CxcjchmgZJ2GJgraMSCOfMy0ZH/n3l0A/eLa8MpyFo
	2HQzCMkg6rOrwECDaC+kkFmfSTgzZzLIdSkPA0fekRnWlxkYVhM8a5RD8tcthMiRq5d7riujZAF
	hM1kL
X-Received: by 2002:a17:903:120b:b0:2ed:1b26:2bf5 with SMTP id d9443c01a7336-2f47ba082cdmr9454785ad.44.1796949363221;
        Thu, 10 Dec 2026 16:36:03 -0800 (PST)
Received: from [172.19.1.51] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990e57sm3495665ad.33.2026.12.10.16.35.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:36:02 -0800 (PST)
Message-ID: <a61cd138-8f71-481d-afe8-fe17357e7342@gmail.com>
Date: Fri, 11 Dec 2026 08:35:58 +0800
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
 <795c41c6-03a1-4cf8-9de7-4caffe07ea33@web.de>
Content-Language: en-US
From: Shan-Chun Hung <shanchun1218@gmail.com>
In-Reply-To: <795c41c6-03a1-4cf8-9de7-4caffe07ea33@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

Thanks for the review.

On 12/10/2026 5:20 PM, Markus Elfring wrote:
> …
>> +++ b/drivers/dma/ma35d1-pdma.c
>> @@ -0,0 +1,685 @@
> …
>> +/* PDMA registers */
>> +#define PDMA_DSCT_CTL		0x000
>> +#define PDMA_DSCT_SA		0x004
>> +#define PDMA_DSCT_DA		0x008
>> +#define PDMA_DSCT_NEXT		0x00c
> …
> 
> Would any enumerations become helpful for such constant values?
> 
> Regards,
> Markus

Thanks, I will use an enumeration for the per-channel descriptor 
registers (PDMA_DSCT_*) in the next version.

Regards,
Shan-Chun
