Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893070;
	b=ZXYVcZlPM1rG0w7qxfIEFZVXyaTtsCtdM+eglKcPl2lldGsv+Ep2NV2m1pjln8QXcu1G
	 nICxQIca7ubkRLS2CqJPDDUtyC+J2jz7EHiivK5sqzvEbmhNrT06VlEKgSh94EE2zbG1h
	 YoJLxqI/VrQNuYr6I6QzV8sQBXrJ+NKmWGnOiybxZsri6MImUIT1vbFHcOjSwRH/9x3Hq
	 EHjpuIxw+531F1QSiEZClxCb9VzN7l4L0Iw5ycp08fkl/aDTKLjWGX6tqzZhDbhrJSBmz
	 3O06VqQCZ4zhK65xgNIAc39KBq08P4nYYkDrQS7W/gCXvI9yFu3gQ+1/txunWFKHdUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GPq7uQPqPKPgohCnh2Bp+2kGIalCDKRegstiTGHLe1o=;
	b=wWnkuFkxtpVo8rQoDyBXY0tvUHpXY4B8MG8NoLWkg0rSSojUjtAUGWS5KrA24kzQ3ytZ
	 OogNgmezLS9zIpfC1g99ddWgALAA295lWTU9swEe9DZzEoJnNEXlJmYTmQ2KRfRtVJuUZ
	 ds4cbN40TkYIjWsL0jHONxQD823Kpxfu6VEZVXeKELZFcOijpWO8nASysNBjh8obZgitz
	 NKNkg533V0yHjeNzWoDM/wEuMkEhMVkgd/zigIx4NWTbpM6b/e/o549vU7BHxJLxLXKuM
	 N2ojer7iR/2bnIz6A6YQusC4MHGtBhvVuYTH0z2TqqhUhkcsQ4wZwjKxI9DpcVfSJQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fA4acA2x;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B8A4606A329
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 08:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B8A4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fA4acA2x
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f046b0adc0so13183625ad.1
        for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 00:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796893069; x=1797497869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GPq7uQPqPKPgohCnh2Bp+2kGIalCDKRegstiTGHLe1o=;
        b=fA4acA2xiAhOGNG0t0uVARSY/apnBW9Y/RB5UdNP2KXzTrp4F7zu5VAsmnSlcCQZ5p
         1NA7vpkpb0G/7N1aU7mejOMfLBX5D6jjlQAi4NZ02db9cSBfBW80k/E1SO/uzfDyAVTr
         tQEwItDIkn8LybOZY/Turtqiiybnlceih4ajZHfDWu9vN2Pk3kA8nk4chIniuEZcPO3u
         eslxfZ/rttFTqng/8vcttT6hZTBms2hxHqN4p5Y2mwSJNIdW2PD/l/Ee2Icg+1onBo0B
         DkJAOC2JXSWIhcp6vc9VQtp/lS/iHD/Q1/i7mSN40EyuOhQUB7k3IGt24ChXffDOxR/Y
         MjDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893069; x=1797497869;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GPq7uQPqPKPgohCnh2Bp+2kGIalCDKRegstiTGHLe1o=;
        b=Jg9LY4jcZI9NJP+GVdy/haAndT0+ktBBP2xiuXpgRhvHbWHz83KYGFnkm5b0q8Jh9X
         M4ZeW1Yteq4+M+2bbw3ny+Bip+yFW0kZAZRwZwtZxJLDGR8JBtx8k7yb0AgVxcA+q4Xw
         GWh2spRuFnt6HexjA7Uqb+bJrxvHRs2SjBJxGwb70ULSMijtT6qgmS7Pv/R6DdNFvg9y
         UpMixVQMyV+R0hbY4JHB41rMeXokk87b8etdslGyEGM19Z9IX2vaJ59CCJ4qKpOaYyb3
         5i0scofb29/AQY0wNFw/xGR9sPWeRQI4U+YD/xLuVj3T5/skbWfQSdnWqOQVpVqQhiiC
         LM6g==
X-Forwarded-Encrypted: i=1; AL+hErEg3wAP+Vw1Ijn+CxkzYPve3HDdnJPt6+RfGDn9TFuWmYR1qiX1viFHboQPpXWmO1T3QdwhC83LnSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUrHUxRXtNaKgetqNmZ0YxKoGn8XknKdXylHVWRA3HeY+630y6
	q7sNUkVMbumib35Ugw0vCy/lB7JiLUh6C4e//sefNLbMiagyZSznU6i0
X-Gm-Gg: AZFdTZcJgA/O1eXc7T3v1NhRxeGwb9paDLT/2cg+1mBjA7FnO7Z1LZNBAj3vnVn9w5y
	0H+5qbXzTsOLhc86C54nfcq0kmEmxboVc9Q7KeAqLPLJIozBCcc87N6VojurblAT/ERRUhIcoFA
	QYLBXSd1rGNQOdko5Bl+SSJQTnUL3xxFTAP2HKOJlEPXuxjWaoEOkcaT33iTQxV2kIKQx8d1YOs
	gC1fHN1IgH7zqgnvPN0owWMTg52Z/nMitFj/DwR92CpgR53D1s/UGEJkov/tUcvs2W6fjYhyxp3
	+VgIZRHWoKWEMRYpmt8VvDEDQkBAIg11eR6brjLEyCh1fU7NJzxc+GJ0isnXA1RzxmalKhDDO9V
	xhg/b6Xl0qtZZryShY42jmmRQ3l+VW/jqEYWm8Cv3OYsw1yW/AMblzkkxI7k/zJb22Yws2PfAOr
	sQ9GmHnLNf3ZWxEvTN9p6SR+kygi2zxawd4KjxejV6Yz6sp7A2HQA0oMtCgWtfcwnPhQoorMbnz
	uZmBpPf2wgn7HabpdWgXw/ApKlNkjwLVz079/nAJ661I+L+B3KxNTR7JOIAsOktMbdijRaDJMZV
	aMNFMSvZDUuvmVKJK2A5fFbj3Wo2EXLTuDiicyHznZLgpjeINUqWTz1Ty/DJ/gLWSCRj22vCjfQ
	rFLge
X-Received: by 2002:a17:903:2289:b0:2ef:d99d:479b with SMTP id d9443c01a7336-2f42c545725mr52109265ad.56.1796893069237;
        Thu, 10 Dec 2026 00:57:49 -0800 (PST)
Received: from [172.19.1.51] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f434deb6d6sm30091985ad.56.2026.12.10.00.57.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:57:48 -0800 (PST)
Message-ID: <0f485390-98d5-4356-ab0d-21af4e7ba0d3@gmail.com>
Date: Thu, 10 Dec 2026 16:57:44 +0800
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
 <b0dc032d-fa43-4f36-86c6-117af5cdcd74@web.de>
Content-Language: en-US
From: Shan-Chun Hung <shanchun1218@gmail.com>
In-Reply-To: <b0dc032d-fa43-4f36-86c6-117af5cdcd74@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

Thanks for the review.

On 12/10/2026 4:44 PM, Markus Elfring wrote:
> …
>> +++ b/drivers/dma/ma35d1-pdma.c
>> @@ -0,0 +1,685 @@
> …
>> +static void ma35d1_issue_pending(struct dma_chan *chan)
>> +{
> …
>> +	spin_lock_irqsave(&ch->vc.lock, flags);
>> +
>> +	if (vchan_issue_pending(&ch->vc) && !ch->desc)
>> +		ma35d1_pdma_start_desc(chan);
>> +
>> +	spin_unlock_irqrestore(&ch->vc.lock, flags);
>> +}
> …
> 
> Under which circumstances would you become interested to apply a statement
> like “guard(spinlock_irqsave)(&ch->vc.lock);”?
> https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/spinlock.h#L642-L645
Thanks, I will use guard(spinlock_irqsave)() in ma35d1_issue_pending() 
in the next version.
> 
> Regards,
> Markus

Best Regards,
Shan-Chun

