Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648973;
	b=4oi6drH/CjLcOjUSRmWxwHY4KsQjEdjiDmlnyQZe3kVfEYjpwSchMeCwLTI+/0bIlXqq
	 bF+p3aUX0CFKpyX7oiTGtA5q1heOYgU53ztfPycb7Z/nS4jkrEumAc64fCDMtnNOgnnR+
	 AmeEPaVjCbcvRbA1D+VzFVinHSi0MYWWtI549Eu+nCYQcm6zzstbVa61B9e89NZhDdxrP
	 0K+2YXwNf53gwgL6xvWB8rv+EeqjGzoxllNuppUM9ZJ8BUxGcgPUtqQ06d8NvFEKVsxRq
	 awl7wEHnhtdpPwwrP4dTAp4P0NTmjMGJVWu3w+9XMSEuT+YyocNBq2dxDTlbp4L94pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648973;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kM/wcXsOrD7AKDXm5j081q+zOOEn3qRH19ByVU+LZac=;
	b=pZC2j10rrYtj4fRkWp7oKUp5wB9khMxiM22y57yU3pkneCujVaPohvpNDPyejDd05vn1
	 jaU359HI9fVLigoJ7ffhPopSdrSNcUy3FBIChTaw4sn+jmgEM9HTK5gsqjHfRYemxTcw/
	 xvbfNO5piLQIXuuddLW14LjbdoaVQXEV5TKwa1q/nPiGmgo9APSeLsEKXTrR1PHGEE2l6
	 AMDRPKr2YR2SUs9UkNow9Y2Fk6ps4URzUYYQJnNK1VQP2RV/pTWXoMJGRX27JnZeltKv4
	 Ikqvv2Imr9438e4Lq4Tq4CiBxW+TJXBhA5MlSG2naOvPWMdjIt6D30dugNfSR/xpk4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=YV4Pfung;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b="vQU/wuBh";
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CB1606A31D;
	Mon,  7 Dec 2026 13:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80CB1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=YV4Pfung;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=vQU/wuBh
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=From:To:Subject:Date:Message-ID; t=1796648958; bh=kM/wcXsOrD7AKDXm5j081q+
	zOOEn3qRH19ByVU+LZac=; b=YV4PfungT0x7zoq+ywKqRZ+OTnFWsicPHK7jiPf/tI2NcJn5/R
	YF4Toi16wEb5ZkauSXrPk93YmiVT25fW28Bw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=From:To:Subject:Date:Message-ID; t=1796648958; bh=kM/wcXsOrD7AKDXm5j081q+
	zOOEn3qRH19ByVU+LZac=; b=vQU/wuBhuEihijOaUSTtvi7RHrZeHtqCVXnqfJwxclZNezCuB1
	dcRQ4TpUrPVPoZys9bxftptVyVU7/D5tZP8Wh7QV5YdPrXGn4X3KeW8vwEUTCIHsWI+zQ2WiztD
	qvPI6jcat8ILaUqHJQfzATmjrZMi4xQsO+UONUTUsohcldaV8R4NEGnXMRt67+E7YpETfkdHGxj
	wZ7LwY6n1lHDyHk6RKLS2Ty11z1wiuixS9+cbrKVw4B9aKUs/492BqUGYQf3tv/53Cp70kDp5sI
	pjF8LApcyZxWvd4UEpIfFQb3VwiaKPXRVEtazF3RNrKcATemhl6U7R9kBonlz75br8A==;
Message-Instance: m=1; h=sha256:o4FBZ734qZQV7rIGa8BOmp04bN7aAqjUU/X109Lh
	oyM=:sG7W9kUnmo/IpdFNwN/1LZTuYSuFNGN+qmrtwfFwMHc=;
DKIM2-Signature: i=1; m=1; t=1796648958; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PHZsYWRpbWlyLmx5cGFrQGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5l
	bC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNv
	bm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5v
	cmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsr
	ZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZr
	b3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRkZXZAbHVubi5jaD4=,PGtvbnJhZC5keWJjaW9A
	b3NzLnF1YWxjb21tLmNvbT4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdl
	ci5rZXJuZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1t
	c21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5l
	dGRldkB2Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:4dfBikJ9
	5Q0kFziPKgbEK3ZtoU6GABhmovXE3HvIjqODyCU8isvp45xP9n4fKNYOghwHxTwwml2gFMe9
	c2a6Cg==|v2-mldsa44-20261206:mldsa44:4UGZUqkllCIkBVvPZdNI8yLuQgegVCSx3z5O
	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
	AAAAAAAAAAAAAAAAAA0ZIzc=|v2-rsa-20261206:rsa-sha256:PhVTlCbmd5MK44N0EYOV
	+ztB8+3R/ncNJKfXp9kMRqshB/2kqVlIyAI3WukNZc8/D8cZDZzHoYO2speyvrsDtlo5QTU0
	Qqfrir9fU5DkgPrNvE2ybaumwY/kmwqJlcN7riUWDwJI5RrPK+vc5XiOzFCJaG/c9OvUV4cs
	duqZt/jugGkVIncIi/b76jn7HsUZlcmjwZQ2GT4Gc+a1Rv+nACRoOf0fkmVyqwIhMXIgXD9B
	gHZVgXqXn0Wn/LVitqNDW1BKiicfNm8EGMsCQPOOFvNBgYnEmpmY9xNiCgZD/yzH/jpRIILD
	0hY6o8E5S7Xu79Q7Aqng3mkoWZGOA4KC4g==;
Message-ID: <b2255c18-7e73-42b9-bf09-50d13d05c2fa@mainlining.org>
Date: Mon, 7 Dec 2026 16:09:17 +0300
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
Subject: Re: [PATCH 02/16] net: ipa: refactor GSI code
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, Vladimir Lypak <vladimir.lypak@gmail.com>,
 Sireesh Kodali <sireeshkodali1@gmail.com>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-2-b8c03d7f69d2@mainlining.org>
 <5af63cd1-031f-415f-bec7-af9866718111@oss.qualcomm.com>
Content-Language: ru-RU, en-US
From: Nickolay Goppen <setotau@mainlining.org>
In-Reply-To: <5af63cd1-031f-415f-bec7-af9866718111@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


07.12.2026 16:08, Konrad Dybcio пишет:
> On 12/7/26 1:46 PM, Nickolay Goppen wrote:
>> Co-developed-by: Vladimir Lypak <vladimir.lypak@gmail.com>
>> Signed-off-by: Vladimir Lypak <vladimir.lypak@gmail.com>
>> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
>> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
>> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
>> ---
>>   drivers/net/ipa/Makefile                           |   2 +-
>>   drivers/net/ipa/gsi.c                              | 319 +++++++++++----------
>>   drivers/net/ipa/gsi_reg.c                          |  12 +-
>>   drivers/net/ipa/gsi_reg.h                          |   8 +-
>>   drivers/net/ipa/ipa.h                              |   6 +-
>>   drivers/net/ipa/ipa_cmd.c                          |  78 ++---
>>   drivers/net/ipa/ipa_cmd.h                          |  20 +-
>>   drivers/net/ipa/{gsi.h => ipa_dma.h}               | 183 ++++++++----
>>   .../net/ipa/{gsi_private.h => ipa_dma_private.h}   |  61 ++--
>>   drivers/net/ipa/ipa_endpoint.c                     |  74 ++---
>>   drivers/net/ipa/ipa_endpoint.h                     |   6 +-
>>   drivers/net/ipa/ipa_gsi.c                          |  18 +-
>>   drivers/net/ipa/ipa_gsi.h                          |  12 +-
>>   drivers/net/ipa/ipa_main.c                         |  16 +-
>>   drivers/net/ipa/ipa_mem.c                          |  14 +-
>>   drivers/net/ipa/ipa_power.c                        |   4 +-
>>   drivers/net/ipa/ipa_table.c                        |  28 +-
>>   drivers/net/ipa/{gsi_trans.c => ipa_trans.c}       | 185 ++++++------
>>   drivers/net/ipa/{gsi_trans.h => ipa_trans.h}       |  89 +++---
>>   19 files changed, 632 insertions(+), 503 deletions(-)
> A 1000+ lines of diff with no commit message doesn't spark
> confidence. Please describe follow the obligatory:
>
> https://docs.kernel.org/process/submitting-patches.html#describe-your-changeslore
>
> and if possible, split up this commit into smaller, more
> digestible chunks
Oh, my bad, forgor to add a description
>
> Konrad

-- 
Best regards,
Nickolay

