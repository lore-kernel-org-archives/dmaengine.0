Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649678;
	b=nr5tvzW1XcJ0GtVi8oqgNaf5y79su/z2tlhlLlU2BVM89qOLnWwSsKcHVddYXHksnzYd
	 dRQbyFfPbzDNwrBmhy/lG4lC1Gpv1pYCAo8H3kZzFZvqd2Kw0otKoP/JGPQBMzGl739b3
	 V50rRWuT54LwqGLtdJhi63hYsB4hg9LLe5SpwyCm/QXQnzaPzzG1mbfTw6n4ckhjPAY9u
	 /eCf5gePL9ON1SXaLamrWSKKt5qYlE2ur3j19FvBDLLkYyN8JgcfBasEj2+FDOWD+6qda
	 NrKfFwY+kKe7UMLZ+QrMrzuABQcmXG0+H0R1oyxwvfYdi1s+Vy32eak38S3U9/1g5QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649678;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eMP27Tler8Bl9OkWueKon4FsgLG62l8XayD3Xs2F/2Y=;
	b=fU103NAUm0yV5yLYHpVwk2JguCbMdN2jLtxsHVg1X0iQmsUl/hJrbtQ+5EwfYwG3kAQ7
	 Zh6LHl9uae/wL4UMfWcQlU9kOTcRK1mP7w9Lgekc30SgFNPlhLHzI7F+esJeAe/zL657A
	 xsDrMdSuKr+rWgwrw0oN++yapAXrAOrZabB5ftPqbFW7icwpDIsVSN3zJD0u+JN2pSW0q
	 ijzdNk/qSQbWH8ucuaB3kZ9hhs+uayCkFO+2BARiLdytbLKRBoy9T10r5bMRaVtRIvYJo
	 I7bVGdEAFd3QzaIMu0WE5IAni1wjVMcqFJOx3+daHzUg2tJSJPoVxZcI/BVon/1TFGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=4stbOHSh;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=KKzBMKBl;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2032A606A31D;
	Mon,  7 Dec 2026 13:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2032A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=4stbOHSh;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=KKzBMKBl
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=From:To:Subject:Date:Message-ID; t=1796649676; bh=eMP27Tler8Bl9OkWueKon4F
	sgLG62l8XayD3Xs2F/2Y=; b=4stbOHShBad59XoUbySepAUB7O4lsLUYyiJYlon62kXI8AUq+7
	2FHAHIjIRs43QFgziZ+r4pLQZJFUN9UZpxCQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=From:To:Subject:Date:Message-ID; t=1796649676; bh=eMP27Tler8Bl9OkWueKon4F
	sgLG62l8XayD3Xs2F/2Y=; b=KKzBMKBlM5Q4IKOoz1TrrR1tZJyUSTV4HG/QxlWTN7uCth6Heb
	EmHzZubl43IdGvahXVFdOmPcIVSv7Tp2sXHSMKhqMQYWZTNm4UsycS0i5/vTUQnF0yS77JEG2KC
	WVinJCilPJKj3B7uOvQVRPzQyIJGmEpHoR+BjZd8KL4Fx5/Hy41ELHBFbwIRf396JghPMmrRX2I
	FpoVRQ9Pp47fDo9nWAzDkcmmqLXYoHDA1XOfYp8QaALeFEwKydjaeQwxslTpf+MZwHjkk7CPvAM
	YiLQisYx/PDG0J2CH2rz771CWWbkVvXDqcijghjXS+1J6z8tEZjee6nLgvoAP3u0qnQ==;
Message-Instance: m=1; h=sha256:LTx/0zHS6s5ylkNJ1LyvD55wVzfvn9RBaMyWlNrC
	mNA=:34DqnlviIZjKDkyGeK/Elrx8B04S/wlgc+jNSH1Gyww=;
DKIM2-Signature: i=1; m=1; t=1796649676; d=mainlining.org; mf=PHNldG90YXVA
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
	dGRldkB2Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:I0jetm59
	SQuq8fSFu2sT0sq5wfnFBw+CdG6/pdGbg13Uml8q/ulr2T0B27rJ2I5WOu/S6THvEDJkX4bJ
	mX65AQ==|v2-mldsa44-20261206:mldsa44:HNEJQDmBC5pYX3VoTbGJyK+NDMEx/lo5jK0l
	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
	AAAAAAAAAAAAAAAAABUnLz8=|v2-rsa-20261206:rsa-sha256:ChvCCRIRaQA9py2G+ZwB
	qkmB+JcrVGfER55Bq6WZnKdS2Mvzs6MI3K/lv5NXxic7YAK10hzqc5sYIZ3OETBJxYquhr5a
	+pzpj5zBfdHq21DMz2vHXVBuagcReZ6W3VZE5Uo1tQx7hUQ6NQX2WVzDW8AjVtMF+yqjzQxt
	cd7yfSvDdEfU04xqhxgGcwFFVDUE5VxuDUmrNvdjljUEBhwVspvJ/n9OfYrXJ9bvaQGwmNXk
	OpSD6bvsfo4YwxdDD1YR+zFayejkD/qLgUtwbO92uCGGEjFNfa5l+tgl+Yhe4ZTEiZe4Ebgk
	c6m/1wXwzJRobwYdrMcdJKNrYuk3FyOqrQ==;
Message-ID: <c8300736-113e-432e-a110-8b3f9c10f3ec@mainlining.org>
Date: Mon, 7 Dec 2026 16:21:14 +0300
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
checkpatch didn't point.me at absence of descriptions
>
> It's not as good as sashiko, but it gets you ~80% there for a
> couple cents (with the cheap models at API rates) or next to
> nothing if you have subscriptions/a local setup
>
> Konrad

-- 
Best regards,
Nickolay

