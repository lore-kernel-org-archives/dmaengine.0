Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337877;
	b=M5h7i6cvukUr5peO42jLpU7plOBpHO2i6bAK7sWwhQZvss4hVDGyQ4x5NxsnCkSrTorm
	 DVgvrtkphZfMJk6NNfJeqBbtCo29dEEooHd2ZIUz1jDpktG+Hdsn7mCIt9qjpywXXSImL
	 BmTqPuiC99iRuPGzl1+0HI9DkwV/UvQGhNYOD12TTnnhi07iRKun/bNivPht08SedJhNo
	 ZdotPLVGuRYxgeXaZWDQFVrDnjDkOSK0+rZO4DqGwtXmtKaWabK1n+3VpsLYCmXCdcVmV
	 TbtDtOLKAy/YZTIKQ1eAiMzo6c0xGTBlnqUpOrzH3PsJGhaqPzFyxwYb+dlpy7yBjzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337877;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=j/AJ+1WjADVGKrxs6yunsRDl6homhymcVyjIoTFqTrQ=;
	b=GNVOu7VNljFForoeFlVHKxMh6sNrD1McBwSZwOUD++/Hh0VwRZo3cNw40vyhCHvmyK8z
	 MR/O6haZ/4KoRVtxW/DNX8T+QhsSG8TvX3/M3Y3kLq8SFoJDZnkx9qH+5yrWn6HILkHqO
	 +mMKfTTXwa6XnqEp1+WMwhJspywP7BQyJjakGzb0CQ9b5GcKVLJMnZQYan0HtyL9k+b16
	 V45Y2FZcqa6+41WtEwaU1E4MevYW4P5SGf1/Kyd+cpyTI1iazmQ8yPl58ZugMUhHQ+UlI
	 OKlavm7HICG4unv6RHYXeWqNQ3Hck9f/qVuwf2p1rAJwO45P1kjOqNEGy4A/Z/FghtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DkCsOS/C";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42883606A31D;
	Tue, 15 Dec 2026 12:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkCsOS/C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 414D31F01567;
	Tue, 15 Dec 2026 12:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337877;
	bh=j/AJ+1WjADVGKrxs6yunsRDl6homhymcVyjIoTFqTrQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DkCsOS/CoWO3cu4DYH39fXpzHOZmYn+201//V1bRzqICqM2xbx1Q3tKmhSspalcAE
	 jlWkIHSr55dR6LBEAzHKAg0YBSHLd6p7LEPtZZ2XYoS6o1UGvzdBGxStvDAkGHUBTq
	 bh+H7woiUmHQykBgZGRx6NNqUySAdh6M/bduXQmkloQDHmf6+7ucyaBeCoJEXqkRWa
	 XsHvwn3KsYxlukouiAZus1pAvRaVNkM6cPb7HCywQg+EWUV1/wQTBOfrY6sAUh5hmW
	 oTvkrFg6p9LokifYgx6rSSZH6zshukv9p7cZ9DlCpmAroVcxz6bO8mifFeYbStev6L
	 Br06ZXHb/8QrQ==
Date: Tue, 15 Dec 2026 18:01:13 +0530
From: Vinod Koul <vkoul@kernel.org>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Frank Li <Frank.Li@kernel.org>,
	Dan Williams <djbw@kernel.org>, Ruoyu Wang <ruoyuw560@gmail.com>,
	Zhejun Huang <zhejun_huang@linux.alibaba.com>,
	Changyul Lee <lcy8047@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/5] dmaengine: fixes for channels registered and
 removed at run time
Message-ID: <ayEzEQZ0hAh9cbV7@parshuram>
References: <20261211152138.597608-1-daniel1.byrne@intel.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211152138.597608-1-daniel1.byrne@intel.com>

On 11-12-26, 07:21, Daniel Byrne wrote:
> These five patches change the dmaengine core and idxd's use of it.
> Patch 2 adds two core helpers for a channel that is added to a
> registered device or removed from it, and patches 3 and 4 convert idxd
> to them. Patch 3 was patch 4 of v1 of "dmaengine: idxd: fixes found by
> an in-kernel polling client", and the others were not in v1. The other
> idxd fixes do not depend on them, so they are a series of their own.
> They apply to v7.4-rc2 on top of two fixes from the list that are not
> applied yet, see "Patches on the list" below. The patches meant for
> stable carry a Cc: stable line with the first affected release. Patch 2
> has the line without a Fixes tag, since it prepares patches 3 and 4.
> Patches 1 and 5 have a Fixes tag and no stable line.

This fails for me on next, can you please rebase and while at it address
Dave's comments

-- 
~Vinod
