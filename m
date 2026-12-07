Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650228;
	b=LjBS/Fuu+FvLifihAntECT77z4bHS3M06EnCqQ+3R7drXU6JCQd7hXeBRtrA4Igb3OY1
	 H1tx7uxzXoCJnQ25Z7S3VhaWGy1TDArrC8Irxb70ryRukZnidAXFyGSJVor114XvMViqE
	 +4jUsc4SE/zlgvyTslqhqqFNZ+I02Sh6FcKwAWAc+vrdCBQZptabqhYjoeqGMNVMo7ezR
	 RbrjP1JGVG1CzIwudZ+XEf0fgFQxRueyimlMJyP2ydb38pIiL/3cBkw3xA+3RVBT5KUf6
	 CO9WWzCX4h4y8x41MaPdWsETAi5o8uVT0xQUr4Y6SJumFesouYPqwMrvYvCri5LFPUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650228;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KYsfHCQBMNy8d35Ud4u9z7pbpekrPyB1KkhvKBSmGuY=;
	b=lLg/hmhsQQGLSy0Vb5+f4z+jOS5dfTIAGLhfs/HrN2wxh3XPfI+F/JgapRowo4gZvYtc
	 roa15h3uuloW6gjPyAhlYfgfUNqeb0GNLqt8z8YB/Pl2mN+7KbjRRLFGb9jmHZZbB0kwd
	 QR2tY4PvkiIyBW13qRq9kTz44WrmpVU7/aJiaoz7/O2JC7ATeAR3vHUjc7J6Ko98+BoqE
	 eSWGTa3c81S0cQSz17okXJnrTOgQ17dvWQuaVsyDIkRMxl4Lw5EuO7n9bq2Ekl2uv9Ni4
	 pPH3rO5grhOMdUgwdqbdfap8dgs+BUdKj6uPJILUJOb+G3zptiJTmcLCmMj9K1/0nYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=H65GuhHt;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=ClZIFEjh;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCC5606A31D;
	Mon,  7 Dec 2026 13:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCCC5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=H65GuhHt;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=ClZIFEjh
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=From:To:Subject:Date:Message-ID; t=1796650226; bh=KYsfHCQBMNy8d35Ud4u9z7p
	bpekrPyB1KkhvKBSmGuY=; b=H65GuhHtwMjagucYT/OgebL2KlZNuIoK64BX0wu95SqmHiyeIz
	/BNsK6nRZnshL/5ARD25Gh3OlbOQb6YL9JCw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=From:To:Subject:Date:Message-ID; t=1796650226; bh=KYsfHCQBMNy8d35Ud4u9z7p
	bpekrPyB1KkhvKBSmGuY=; b=ClZIFEjhn4O6XKjcDFr9cXo/H8XsAKA1TPbJB8k+oFzlUCQnwb
	5CDYdCNU6SKQSjii2tMizZTcdI/viIRaYI54Q//XXZYP7iNR+u3yiUll2jASsrF4/z9xQ4818GU
	MWN2JFeYu7EERemxBk1CGpDjLdd6V2Q5PrSKXWH/OBSQsfDfm0o41b2TjJMILoeJMn/z0YQg99O
	FFPVBzxdeqw49az/51OC8XMiouND93q+OtNMHFCEm+fc5d+4oxEa78h5OsHzXWUtQv5jg6Q2tMY
	VnSHxWtSZbYJDrKh7tHjCUA4flDdfHiACdKUzViapvuMYPbG1skQ2gVoPUba624C+qQ==;
Message-Instance: m=1; h=sha256:A1C8jQsRMVMbaAd97lrmVIwIP7BQY2deV7LRk5Tq
	HOc=:nQ7IFuw1NC3PJ+ssb/6hnwY/hpbJwxUKKx8bsXYK1Yo=;
DKIM2-Signature: i=1; m=1; t=1796650226; d=mainlining.org; mf=PHNldG90YXVA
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
	dGRldkB2Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:/g51ShIh
	LPNhQitPHQbNdsLR2+Ml/M2RnHq00dCSqF4dYTyJkbv/oqyCNS60Lh6FGX1S/OqBfvXxy4er
	IAdaDA==|v2-mldsa44-20261206:mldsa44:Nf45KiZNu+Z8IiUKL0S1s0SUhAp3ZzTk9S9p
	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
	AAAAAAAAAAAAAAAAABMfLz0=|v2-rsa-20261206:rsa-sha256:hcAXKHzQXl3zhkxPmgXN
	Kb3Rz/9JUo5CzqQIgR6adpiL2Ivrb/03sLDrVQDJ1IsSFh5NzZTHH+sNGtQY8uHsGgR1Nvi7
	UdlDd4PbzRRIvt6YRzvHL2ygmqnDdtk3+PDKac553E/RmWeLIy4Gu3hrnl+JmzTgsjKtHhZO
	arVI8TwWjHdr9ekHhs+4gbpUg40hFdlI5SNRMNQSszlLJdypOJ30QhuqVMxlITFKD9OeFmvy
	x9bi+sicOLoksBVGNGPtdY4beH2upb3SK3XVWHmQFpgKnXY7eu0tD8C19iXWUuFEMesjREne
	zbU5JEyajLLjrnnEY0hKH18aGvPwpK8U5Q==;
Message-ID: <f69372ad-3068-4fc6-a715-a25c6ac6588d@mainlining.org>
Date: Mon, 7 Dec 2026 16:30:24 +0300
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
 <b2255c18-7e73-42b9-bf09-50d13d05c2fa@mainlining.org>
 <b6148897-af01-4e76-ba4e-375a6f3d3d42@oss.qualcomm.com>
Content-Language: ru-RU, en-US
From: Nickolay Goppen <setotau@mainlining.org>
In-Reply-To: <b6148897-af01-4e76-ba4e-375a6f3d3d42@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


07.12.2026 16:19, Konrad Dybcio пишет:
> On 12/7/26 2:09 PM, Nickolay Goppen wrote:
>> 07.12.2026 16:08, Konrad Dybcio пишет:
>>> On 12/7/26 1:46 PM, Nickolay Goppen wrote:
>>>> Co-developed-by: Vladimir Lypak <vladimir.lypak@gmail.com>
>>>> Signed-off-by: Vladimir Lypak <vladimir.lypak@gmail.com>
>>>> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
>>>> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
>>>> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
>>>> ---
>>>>    drivers/net/ipa/Makefile                           |   2 +-
>>>>    drivers/net/ipa/gsi.c                              | 319 +++++++++++----------
>>>>    drivers/net/ipa/gsi_reg.c                          |  12 +-
>>>>    drivers/net/ipa/gsi_reg.h                          |   8 +-
>>>>    drivers/net/ipa/ipa.h                              |   6 +-
>>>>    drivers/net/ipa/ipa_cmd.c                          |  78 ++---
>>>>    drivers/net/ipa/ipa_cmd.h                          |  20 +-
>>>>    drivers/net/ipa/{gsi.h => ipa_dma.h}               | 183 ++++++++----
>>>>    .../net/ipa/{gsi_private.h => ipa_dma_private.h}   |  61 ++--
>>>>    drivers/net/ipa/ipa_endpoint.c                     |  74 ++---
>>>>    drivers/net/ipa/ipa_endpoint.h                     |   6 +-
>>>>    drivers/net/ipa/ipa_gsi.c                          |  18 +-
>>>>    drivers/net/ipa/ipa_gsi.h                          |  12 +-
>>>>    drivers/net/ipa/ipa_main.c                         |  16 +-
>>>>    drivers/net/ipa/ipa_mem.c                          |  14 +-
>>>>    drivers/net/ipa/ipa_power.c                        |   4 +-
>>>>    drivers/net/ipa/ipa_table.c                        |  28 +-
>>>>    drivers/net/ipa/{gsi_trans.c => ipa_trans.c}       | 185 ++++++------
>>>>    drivers/net/ipa/{gsi_trans.h => ipa_trans.h}       |  89 +++---
>>>>    19 files changed, 632 insertions(+), 503 deletions(-)
>>> A 1000+ lines of diff with no commit message doesn't spark
>>> confidence. Please describe follow the obligatory:
>>>
>>> https://docs.kernel.org/process/submitting-patches.html#describe-your-changeslore
>>>
>>> and if possible, split up this commit into smaller, more
>>> digestible chunks
>> Oh, my bad, forgor to add a description
> Please also run b4 prep --check for the next submission which
> will run checkpatch on the whole patchset, it will point out
> some obvious problems like this one.
>
> If you're into that, you can prompt an LLM with something simple
> like:
>
> """
> We're in a linux kernel tree, don't build it, don't edit .config.
> Review the patches on this branch.
> """
>
> It's not as good as sashiko, but it gets you ~80% there for a
> couple cents (with the cheap models at API rates) or next to
> nothing if you have subscriptions/a local setup

This series was made using deepseek and local qwen4, and I've sent it 
for some feedback
from knowledgeable people

>
> Konrad

-- 
Best regards,
Nickolay

