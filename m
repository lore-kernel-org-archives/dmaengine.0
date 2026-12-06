Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563881;
	b=zytkt86j0eBXMk+7vaffB/Mni4/Ltsga0cqlfUl2Ia7wEd7HYpQ4My44/OcDJBsFxA/l
	 GWyb/SDRLG5uXGioAbYGm+5HmNHGpprcoqO0ov4l41GTK+kkzW6totkWxAp1SFazMoqaV
	 NC+g6PqqyUd0zx6mdCUet24gB7SoA6+KRmiuYVw8yz1eMHWmUmugDQtDWIQBWTo9EKtgr
	 KjQ4oDV1bXqEapyChB/HLAku3xwWBbCh7ClfkzaL8Cw3Sp7I+4Szo+57LXrKj0Z0HVGYc
	 osixvU8fxjXvHfzCe5YLD+jxW6ZGz74ez+c46qGQ8B5FEkkUvdg/3gQusjGngfKw92Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563881;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:From:
	 To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fmFMUUvcxrVDWbZMXaumlmXmpn3Y789shOUsmEo0E0o=;
	b=23bWNBNviwDrRA7YkCZES953hFaZm32SRMoFiTqlVr+dl15vctywwH9yJqcBtxWdPQuQ
	 KNYaWDmFcxxwAkJMDgwABl9IvUHXUe29zPAXmCjjxM8JDIrmWIzPsjfLk1qye5VrD0nmG
	 B8ssDO5sGEWXeb0g7z6mCze6JhJ9yxHS0TQ1VLLzh+4bzHVtWZ7E9qES5tWtodxmtDqMH
	 1zYFn5NAPErL3KdIvXMno/MGud9493ESOEmbhJYXF3Po0b7ZbhjQM0X87wuSK8l3ESq3T
	 4+NM2vrpdfHONAYu0n093AI4r7P6f7KoANw5byBBRcRv0+xWCKRACpFa5acebVHvzuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=JOuUIuTu;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=epunFdPW;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19937606A31F;
	Sun,  6 Dec 2026 13:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19937606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=JOuUIuTu;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=epunFdPW
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:From:Subject:Date:Message-ID; t=1796563855; bh=fmFMUUvcxrVDWbZMXaumlmX
	mpn3Y789shOUsmEo0E0o=; b=JOuUIuTub4QLcoyxM6hubs3KVr4FjPefbUd8Vx/72qdjg+hH6+
	tGV3binz6Xmlp8t7e2gIFWC50NONleqfDYAg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:From:Subject:Date:Message-ID; t=1796563855; bh=fmFMUUvcxrVDWbZMXaumlmX
	mpn3Y789shOUsmEo0E0o=; b=epunFdPWhze49HcJL1wIlzR7JurA2nNvcTBv+qizn+lFGeGOnb
	LJ9rJrA0tnHROFGI8FA3vkT7JMpF0l6yOp9OXmIaDgFCW7dn8Wd1eLieznSjSI69NNeN/7iXqMh
	o0V+MTQ59O+GTwqJ37EICBZhvMzJM8wzwJVuG+MK+b5Ohnu5Hyc7X5OS9X2DeC1HVr3ddzVtV7p
	7FtZtYg3Hr2efNsJgcqOQapIkPMFHZcfN5F8El0osIlkG79FWG2nOXeplyS3DcVOAya0CuFVysc
	HFYGHnARBpBSS2l1Mvb51VgDRH9MfAEVpWQ60lHqBK6O/ldA9lmXNbDAg96boLQ7GSg==;
Message-Instance: m=1; h=sha256:BaOJiMXgbrse+JJLbmN+VlGxyPaJckEz37gdUQfi
	geo=:UAoBpoHVs9yNExoTAVPsH4IMW009V7iQ3VOM+kJio84=;
DKIM2-Signature: i=1; m=1; t=1796563855; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHN0ZXBoYW5AZ2VyaG9s
	ZC5uZXQ+,PHJ5YXphbm92LnMuYUBnbWFpbC5jb20+,PGVkdW1hemV0QGtlcm5lbC5vcmc+,PEZy
	YW5rLkxpQGtlcm5lbC5vcmc+,PGt1YmFAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,
	PHN0ZXBoYW4uZ2VyaG9sZEBsaW5hcm8ub3JnPg==,PGFuZHJldytuZXRkZXZAbHVubi5jaD4=,
	PGRlZXBhay5zaW5naEBvc3MucXVhbGNvbW0uY29tPg==,PGxvaWMucG91bGFpbkBvc3MucXVh
	bGNvbW0uY29tPg==,PHZpc2hudS5zYW50aG9zaEBvc3MucXVhbGNvbW0uY29tPg==,PHBhYmVu
	aUByZWRoYXQuY29tPg==,PGpvaGFubmVzQHNpcHNvbHV0aW9ucy5uZXQ+,PGRtYWVuZ2luZUB2
	Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4
	LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+; s=
	v2-ed25519-20261206:ed25519-sha256:N7J20YJoWNDA0ZJI4yNOP7CxugLaMscGCQvp2ix1
	7TwdH77VYKXs+Ew8/GuDwJZTCm4LYelgn4Vyq5qMu8FjAw==|v2-mldsa44-20261206:
	mldsa44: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|
	v2-rsa-20261206:rsa-sha256:oxnCUUr4CVf26FKuhtwNO1KPa14q9we6HO4g+UBJrM4UEUQu
	BOwA625alorbJymNx+G+fCHFBqSjGfUHxEcJMNYQKsZHuXue1UTD7hrK1CNmdOtceSYM71eA
	t1jdvO29ZcxXAfTVVsDc3M4oqW/n2cusjRKFzpUtVzTm0OaxZIf5NfAUwtL3D6mDLV5TU6d0
	GMx+h2TfckySkLvs6LtQaH2GxgkOcntUzWcrIfYi5nBYWxLu0zuziPrPuuMVCwUpa2c/S8S1
	ynlbu7oxlTt1ccyJ0zTgI4tgFF2InEkFbI0KE91nDTS4f1zH4RUaiJvhnjmQ9eZullIMws6S
	oKz5+w==;
Message-ID: <b817687b-c211-455d-bdd6-74b5741b84e1@mainlining.org>
Date: Sun, 6 Dec 2026 16:30:54 +0300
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
Subject: Re: [PATCH net-next 1/3] dmaengine: qcom: bam_dma: report residue for
 completed RX transfers
From: Nickolay Goppen <setotau@mainlining.org>
To: Stephan Gerhold <stephan.gerhold@linaro.org>,
 Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
 Stephan Gerhold <stephan@gerhold.net>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Sergey Ryazanov <ryazanov.s.a@gmail.com>,
 Johannes Berg <johannes@sipsolutions.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
 <20261203-qcom-bam-dmux-qmap-v1-1-abc2e80a03af@oss.qualcomm.com>
 <axKRmSq4vQwAlrgM@linaro.org>
 <a5cf7ec4-95b9-474d-9000-dbf533f2ec31@mainlining.org>
Content-Language: ru-RU, en-US
In-Reply-To: <a5cf7ec4-95b9-474d-9000-dbf533f2ec31@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


04.12.2026 14:31, Nickolay Goppen пишет:
>
> 04.12.2026 13:10, Stephan Gerhold пишет:
>> On Thu, Dec 03, 2026 at 09:40:52PM +0530, Vishnu Santhosh wrote:
>>> For device-to-memory transfers, the BAM writes the number of bytes it
>>> transferred back into the size field of each completed descriptor in 
>>> the
>>> FIFO. The driver ignores this and always reports a residue of zero, so
>>> clients cannot tell how much data was received.
>>>
>>> BAM-DMUX needs this, because the modem can send packets whose length is
>>> only given by the size of the transfer.
>>>
>>> Read the written-back sizes when a transfer completes, and report the
>>> unused part of the buffers as residue through callback_result. If the
>>> BAM reports more bytes than were queued, mark the transfer as
>>> DMA_TRANS_WRITE_FAILED. If a descriptor other than the last one is
>>> short, the received data is not contiguous and cannot be described by a
>>> residue, so mark the transfer as DMA_TRANS_ABORTED.
>>>
>>> All existing users set the plain callback, which does not receive the
>>> result, so they are not affected.
>>>
>>> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>>> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>>> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>> I think you should coordinate this patch with Nickolay, there is a
>> similar patch already on the list. (I haven't checked if any of the
>> patches is preferable, I suggest you both cross-review/test and pick
>> your favorite for Vinod to apply). :-)
> I need to test a patch from here
Replaced my metadata patch with this residue patch and ipa2 still 
working, so I'll use this patch
>> https://lore.kernel.org/r/20261116-qcom-bam-dma-metadata-v2-1-aade3a42fcb4@mainlining.org/ 
>>
>>
>> Thanks,
>> Stephan
>
-- 
Best regards,
Nickolay

