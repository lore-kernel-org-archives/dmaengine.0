Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633967;
	b=YqzM11QJenYVbPUyjef0nl1YjHXOxZpKDKRUpkbenHYblAlXMuODjB8bFp1/bRKls3Zi
	 ICrGljoe1aV0qhr4D9PqMCAx19LzXBn/uFwHBRCxul7mILlOB8zFxct+oxAF+Q/B9KsQW
	 H7WhPjXPOe/UyS1i7X1DZxsMT95LdVlsb8puZC3047kTDfpKCjHd5iNwJ0I+kZbqOTBsI
	 SyJRzeHAM2DnjiDA0b5fsiKAKgEKp+D3dQ66r8BjIh9BF8JsdUlIhy+fKKFG6lM6xnNNR
	 16WHDcwsZvFyl10Sq702R0NaQo/92j/wt4X7VkLNas+eA3CrtSZmUVdLTv+lZJGsiRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YBOxvp2g6CX9O2vPLeHEa7XwHHiadnTAIJ5rrFWqO7M=;
	b=ClHjeGcyY3OuM/43bYQWmbAz49qnmvTcDUTvY0DaBhDuyb/jSip7yrJjw+5HbBcL+YiQ
	 YdX1O3/EUGTnkNe0JbKyX8lZnDIdVQwC8f1v1Ei0m0Ka7tOjj3/rkeUvlxUjVVVsy6xV2
	 W6ZLjfl0mbmRtuzeqTK/QzrJhaGrTjFe9Fw4mxybIDxfVmv4nxCWBnOUZg1rJPL7t3Zi5
	 q6S/oH4QknRSPdNZ8FDIn02d14Tft8IADSJQMXkBvVenzqGOsX/ib/qCcgk2IqGEMUhcp
	 ZKj7Ys9+qdwEszJOFqUic5+qTJEYIjpYXuyN0Yfy7eIFVhNQ/9tbH7OscVPa+S4/U4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ok9FGosB;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC2B606A31F
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 08:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EC2B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ok9FGosB
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so231585b3a.0
        for <dmaengine@vger.kernel.org>; Mon, 07 Dec 2026 00:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633966; x=1797238766; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YBOxvp2g6CX9O2vPLeHEa7XwHHiadnTAIJ5rrFWqO7M=;
        b=Ok9FGosBkHih3jg5x9YUuuABz+2CX7xpAK9pqse0tsPs/TK6fwdg3TceuxU0bDaeDf
         5suj95F5NbU/4rlQQui8UoMISK4LO0jXof4tCaowaqPZW1xn9IYD7bLuyyI8Kc0tWZgi
         RA4/bPZGjyzkKjozoOYFpV7/gH0NZNkLNFGRsPPk/QiEP43c77yBTFjxn4MRJGntRDU1
         SXZjyKk4GGJBlbN74sau5IXV1kBnBkzoRB5IjNKR2YKxsgcm3AJirIsw4ea0ucig8oqN
         lmNNe2Q/jf/gcnnUGpNpvuyiJgyZHUu4liAhIqYlLboWimrp3PNzRz9ZFClYuYe1Rf91
         eqtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633966; x=1797238766;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YBOxvp2g6CX9O2vPLeHEa7XwHHiadnTAIJ5rrFWqO7M=;
        b=Aro8HZ+Pho3o/dndvbgX6CoGsEpDOkO0vOLoRvmdOd/z6452pub0ZUy9pxBaBN9VQY
         rSeZlp6KCkxojeIrKWY8d0mkF4GToirySjQPeEAQI+YDKPWQ0LbHr/sig/UarDs8rE5R
         WGVFu2MWd/9mfAiSc6ATUCBKvt7RbfSr/5IxY9B8R0gz88CIAXaZmugxUgItVr+jJOiV
         ZpTE4GEzyzaBrdBkYadXjriE64jrlXXbSL1YblBXDq5hvM5BIAACXZPyRMXzaWrYZZ29
         BJD5JTQFsDZLLzuzXBS2aUYUr3z9sgKw81v0ElynKkJhkr38C0/bt71dKK+gShj2jOfH
         XQxA==
X-Forwarded-Encrypted: i=1; AL+hErHizn5xvFN9KLVxlLciLgF6tWDX2lleEK0SVdfw0Nu9slqdYchhZo805+R6zQ7O4YA7ibmff/61tBw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG/TV4ixGwX9hdwQRepOd01kPGMYla2wqGnTxUC6k/ciqo4BEp
	e8Kk99dMVqC0SHzePPV4aBbGxPojElBrxzG5JDxEqzNFD5wUitKCHiQ5
X-Gm-Gg: AZFdTZfd7YzZdtzGsjdByogFY/jq7dM6A/m0SJ+GGB9IP9LvyukFhbXEGV3nxUWP0Zh
	uZeQs7hJJOJ1M9fgZpyVB9RWR2eAsh+r273koygUxz6BsM7giAIiIc2hlCnzF+6YyE/WyL/cn1R
	Pbg+wZDbqC5O9ZOadviTVdWAdfgQBdQK33vWYPaObGOcQ449jn5MXQ/6o2PM72nSIr8iDEwXKYt
	WOJe/i1XvN6TLD+vv6XU0DWcRvhZT9DV8FlP2Ek9yPNgI70IY1Y4Tg3RCa+l/b536m051e8WPg5
	ykYTgKNM0FNGiwLtc8UnkI8peA9OE8ZNnRrBQC00IodKAJJY37X4pYqMLjmY0vDL+o41F7531ha
	Lls6TAhYmALqvhD84aTRuFADA80uXbDsELrEcUKPgqObS36pTTsJNjgvirypoHsP0Gn15rJviVE
	TREqsmg+FCqrCV6QnZc8LZ++xNBI1nDkV6tr84098bY0T+8Eo2j4SE77SDvwADq/y22eXbYANy5
	DYlz5+T1o2bjAnArSVrLp+YxpS0B+2JZ76ORRS4SbHBEPQ6wuME0ts72y7ujy2DELIdgQtZDCZg
	/j7SBLlnLFxVOpE5Ec5rP0P91e05ie3KwXNm07KEkOcPnC8O7GDZ8aL7hmTo/p//yjw35Fwz8A=
	=
X-Received: by 2002:a17:90b:3ec8:b0:3b3:b915:2c03 with SMTP id 98e67ed59e1d1-3b5e0680de6mr9197475a91.31.1796633966299;
        Mon, 07 Dec 2026 00:59:26 -0800 (PST)
Received: from loongson_v3_patch1_final.eml ([177.2.22.192])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm15771752a91.14.2026.12.07.00.59.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:26 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: Keguang Zhang <keguang.zhang@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, linux-mips@vger.kernel.org, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] dmaengine: loongson1: reject zero-length transfer in prep_slave_sg
Date: Mon, 07 Dec 2026 16:59:12 +0800
Message-ID: <179663395238.19732.18267698097240982512@gmail.com>
In-Reply-To: <<179663395238.19732.4617208337571372786@gmail.com>>
References: <<179663395238.19732.4617208337571372786@gmail.com>>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

ls1x_dma_prep_slave_sg() returns a descriptor with an empty lli_list when
sg_len is 0, and ls1x_dma_issue_pending() later dereferences the first
entry of that empty list with list_first_entry().

Reject the zero-length request so no such descriptor is queued.

Fixes: e06c432312148 ("dmaengine: Loongson1: Add Loongson-1 APB DMA driver")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
---
 drivers/dma/loongson/loongson1-apb-dma.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/dma/loongson/loongson1-apb-dma.c b/drivers/dma/loongson/loongson1-apb-dma.c
index 10a1920ff6c2..d24331292d49 100644
--- a/drivers/dma/loongson/loongson1-apb-dma.c
+++ b/drivers/dma/loongson/loongson1-apb-dma.c
@@ -297,6 +297,9 @@ ls1x_dma_prep_slave_sg(struct dma_chan *dchan, struct scatterlist *sgl,
 	dev_dbg(dmaengine_chan_dev(dchan), "sg_len=%u flags=0x%lx dir=%s\n",
 		sg_len, flags, dmaengine_get_direction_text(dir));
 
+	if (!sg_len)
+		return NULL;
+
 	desc = ls1x_dma_alloc_desc();
 	if (!desc)
 		return NULL;
