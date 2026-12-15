Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326196;
	b=Me8RMHYYR8xbVYaeiMsCEupidRKJWQxA2ownktX4LxxsfjXpJjxkJgH8ug+27BaCOKJR
	 ndqBs/Om+ihL+uLw9O0S8Q8VD6HEKqRcliFWcrApi3+Dqbqv7ZQESjM/epXXX/e0RD6HQ
	 viJQj0fpug1gLqmT2gLBREIRcSpcYHe4v15ovCPjevp5uUKdbpaYt1LZzKC+y1b5VEIHZ
	 tuwCe3TGYtvvx06eT/l3/pUIIKm37XqprFKp7jllpYLhbOxUD8/XePNpioJBa33+YCKOh
	 jW4bSLKlpu0BHy0AA4ryILZqnhr5Hh621rMNdYdsqnG4hHNyPmtuTqRzusZb2f9EE7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qgvEOA555ajiET3lXf9TVBIXF88VweOGMr5Cgvitpoc=;
	b=T3q3jdLNTjEHDBN5s60/IghHBcwwQSGwpJLGKPWcGOz9A+JX+3XnVdmguGjhtrcd8Q62
	 jjSTDDE+ggwSMBZZI9yjausL8w2QSPU9iV9JT+2dcpUqK6wT6VptPpKiGjXTWc/63v2S6
	 /r1677e5Rc8qx93AQU8j/yk/y63kX/pYd3dUTpeTh3Mf0ubuRzc5CuSPINHgXE1Zq4l8V
	 mwOpXboahkzkd6KsX+tWu0wK2VV+oBbW5JJnDwrOadYaQdKH0hIrSZiEOZxj2iS+ioFPp
	 msHfVDrh5/gpumtSdtyuWlUbIPJgpQd3RD2GLRv2D9Z6LoKci5L+sWrUBCS7j2WImPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="bqWb+/+3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Y/8Qtq/E";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C395F606A33B
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 09:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C395F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bqWb+/+3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y/8Qtq/E
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nDRN1748462
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 09:16:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qgvEOA555ajiET3lXf9TVBIXF88VweOGMr5Cgvitpoc=; b=bqWb+/+30aC49c9r
	WThO1mXlAk4j8IIcI6qlj9SNNX+ySZzhW5r3oV2GHCaRdVFlA9XnGWxW9kZ6Kc6+
	DryelURJAgDt+5bFMISpzCcdDwdsS8xvQYCINYKz62Wijqa48j3VwumjwDlfQLBM
	M1iIvQa7qGrp7SL6EioKCLmQsPa9RuAstPXWsQyHqpgc20bONk8h9AlptMpuSjDt
	tOnv5V+tpXVtWxWbU0lRdjuTaI3SOQJ33LfwdfROSMfRxgWv7mtTzOYtmrPBU2Ji
	PW1iBDxHgMY2bIo1VZD+4ciHsSyBhPZCikLqop55/fL+M8bMu+52Asz0lRTzwfsy
	qCOKgg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0m8j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 09:16:34 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eafd730b4so658021cf.3
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 01:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326194; x=1797930994; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgvEOA555ajiET3lXf9TVBIXF88VweOGMr5Cgvitpoc=;
        b=Y/8Qtq/EaExhHFgEjLMi5RdiUfH/HzvWlWvX81aVhkhFqePc3srzGYMGhIjO6As1yA
         cJJFz5heGkVfBahnhOpFxBSJuQV9U5Ld9yhed6HUQBA+hTjqsNqtw8c5AL1mYYscmIt/
         5UHALT3ygjWGF18sZHtX6Wjd08OV/aihJ5nIVANhm8iEy5If8bCuNcD1M2TC6KjEY7wj
         EQwy5gcbDh+qEdUPrLPz0pnIkWX4i7fmbyTpEGUyyH/JOMb7BAsM6SmsWesZuvksr8Ap
         UqHY5Q+QiwfwxAym4rAxP21mW052KqyiJ8A1gp4iufXEUt+6Z+lNF5kB6BEtKca7Cgei
         Q2vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326194; x=1797930994;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qgvEOA555ajiET3lXf9TVBIXF88VweOGMr5Cgvitpoc=;
        b=SxNFxAW/T2uR9c9Tmhb6usJ2/piw7KslgqMp9zc3W2VSSUCCLYxuev/C3fgi2tfcU/
         cJnT/bDkX2NshfF9Ks2CTour8kXYY2tcwigoffhdyLSFmn9/e5NGpB4q497Br/vmRAMm
         EXyGxc7bJ3S1hjvLk+JToLWkADn8awslhG6O1jlV1SucTCrcGxpSPojuS0FvvHEX8Ew3
         Q0r7YLBblg0xcr5Pz+ftG31JeohuL0XmZoFlvUcPbUGztvZSGiyaqx6UmtB0Lu2mZNhg
         qu3tovQrySdhVSjzHrtk1RbDSAKxmHse3AfNMx6jYXFPoeoMMy686oxCv1DnzfUchT64
         h1ww==
X-Forwarded-Encrypted: i=1; AL+hErGK7hO8yTqdXyxsLQx85T1HK5SpB16tZ9ymX6mo96oq/m1cSOgBx8PGgzIpGlmG6teoyEUNGxe57ms=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/+BkmA38DziSglhf3XCqW8R2IRje4v1QBtRkJjVNZgjwekIWp
	uf+HgxVU6UF9vcO3Kt8elXWdl4zry+Sh+RdumWk25+TvqLPVxuKZmSuTjIi6l4Wg9pgIm+1NjZg
	CtmUTmyx/cY2Evi+/cbupS3nBMmLTDhf50gBtbRsiNCBH6PPvqJFqB8Is5gVdtAQ=
X-Gm-Gg: AZFdTZcE8GVW9/SSKrFosESOTF51Tw+GPyTldivgSQAxWSdPuV0dieeHAHF4yN+Uopf
	m8/pnqnsDk3TaJ9wRY09RsgQmogIaPzJvRU9Zp0Lh4CAQp0MH7ktNuK3Wwq1oUuUHcpLK2eotyl
	m/gZH1EpwuKfTUd/laJxX5xW9rBZH3Tmb5Yp3Lj5FrTcKbqfEEP/JF0awkzjnHxiDdKFTyD3WGc
	fDn0T1sTdctIRZ9vj0SH33ALSbas8Mz/BrrLO1R4+X3Qdrna4bwdr08D31TxRpsMko/n07+EQoD
	gx6/FnKuDeLSL+Xtr5KRzXGyfDx/RxrLxG+lc8cLONmfR4U5Tx/0y22j5W7sck0sIRWUmkbMExb
	LInNsn4SmaIQNye/h0eiXouolUa33AzDf20hoaAVyLUX5+M9kve1ypvWZyBwqSrjsGBoPq7g=
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30159041cf.5.1797326193846;
        Tue, 15 Dec 2026 01:16:33 -0800 (PST)
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30158641cf.5.1797326193256;
        Tue, 15 Dec 2026 01:16:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565791a2c1sm34945466b.85.2026.12.15.01.16.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:16:32 -0800 (PST)
Message-ID: <3ffb1ce7-9785-45a3-9c3f-78f2e6cf0431@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:16:30 +0100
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
Subject: Re: [PATCH v3 1/9] crypto: qce: Limit QCE 6.0.0 BAM FIFOs to 4 KiB
To: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org
References: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
 <20261215-codex-qce-dma-bounds-upstream-20261201-v3-1-fba1486dbf2c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-1-fba1486dbf2c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX1Vv+HymqgHHH
 PepsJ0MPW6LM1duG0/3T0nxVXpQeIBM2+9DE/bAfr8Jo2Td3xzbsf53Y2KnrPryq1S27HrIdTw2
 vlqPJ7gUjVXaNTll5oBAtDHdTQElktU=
X-Proofpoint-GUID: rLBwIhQgxApBud-xylbIMKoLb7k0Ip-m
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b210572 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=1rndLUncH06n3UHbdhQA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX4D6nVY1Ma7M8
 f9iMyVh5b8O24XB2Rtm15vcE4DL+L1BOo0yEiXtRWp+rWZOp8EDVwkmjR8qZjW3cdlr4ZTijDJW
 0P1rxJrCrFtxyZkv3PQ19tGWaQEfHRXpT59p8IrXy5uiZ1R2ugowprdlEZLoxCAy7h+2Yb5saNp
 47emrLgj75k6LIx3s4jwp5WLLO6u2B+PpAZ5Nz/heQRaiZUQoGkHxzz+87740X9GqzMkT78XRQr
 fyiOzEuXoMouDYoA76el4UPKw+yxAidzTGuXt1SfTzS5hGO8YqGTYfj5b7c3Bs0x4fdbOc2km/l
 E7hLvifo+VnJAAvTTgndU6pOvNJAsUxJs8VmwVFMYu+7/bIyEgeKqdVAhZFQHxlzxHGigiWV46G
 oOQ9LHXn7Ndf05z+X6MPofLGh388F1NdzLI9hI9rHqJqogA4Y+77vPdm3EflXu2hvseoFJ89mxz
 7Rl50sy0MEQt9GeGBHg==
X-Proofpoint-ORIG-GUID: rLBwIhQgxApBud-xylbIMKoLb7k0Ip-m
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150036

On 12/15/26 2:01 AM, Wenjia Zhang wrote:
> QCE 6.0.0 requires 4 KiB descriptor FIFOs for the QCE BAM pipes.
> Programming the driver's default FIFO size can cause an SMMU fault and
> leave automatic crypto selftests waiting for DMA completion.
> 
> Allow a BAM client to select the descriptor FIFO size before the pipe is
> initialized. Use the configured size for descriptor placement,
> wraparound and consumed-descriptor accounting. Request an intermediate
> interrupt when an explicitly sized ring cannot hold an entire EOT
> transaction, so that the remaining descriptors can be queued.
> 
> Read the crypto IP version while the device is resumed and select 4 KiB
> for QCE 6.0.0, before any pipe is initialized. This also covers Molokai
> without depending on socinfo registration. Retain the existing default
> for other IP versions, including 6.0.1, where the constraint is fixed.
> Reject size changes on an initialized or busy pipe.

LLMs are useful, but what they output should be reviewed.. Please
rewrite the commit message.

Konrad
