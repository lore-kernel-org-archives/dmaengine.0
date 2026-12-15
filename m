Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338258;
	b=vY7s52ptf1XWYJj+clUQoXUAXabQI9ov4j6GYkG/F4NNX3r+XmquNqjlNgkRhHViWwrI
	 dtPFk1Amxau0iVV69+MTdnFzDoaKIdFsikni61NsbVY0HssbiDmcg9PW2o7pB0zrY0i4E
	 3ce+dGVOjpjZmbTNKhpb/fg7bQItiMK7rZwUyj65e41zxetJGfeDAkZ031zgC5t72BmYq
	 6qOVIPjMFFUoFum50qD/ZgsMZqSwAFY8gC7b9e4VCgdqeR6NDle1jlwNDEzUrIKZ942AK
	 acHtp3hLoFYL8Ns1Ahqr062h5OsfxaGSoqEY9/6/5LLX3wPNoWO7S+/O39+0QY9D7yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338258;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=CZEyUBNidgcJFKADf9S+R5hk9qhHn0bM0eYwbFynIMs=;
	b=j7omSz52AAEOjM1ir5bDCzEl95HYreAN6eq+vUt534hbf8b8axmOzr+o4hc/y/7yGhC7
	 JUIqz5gzgN6fSVji1eXfGfz4Sc9dbcYzgeanBzdUIFv9TFMQAw6TZ7anXLhQ9I/E/h86x
	 v9JzM3+wtwldSEbZ+Zp97FwvVY57lunQstV+HKmvXFDRoGmzQIyUnRAm8AqDTkeiQ8MMh
	 6BAg6JuRqqtclpHSBPN93/3H4ojz3Y9ag1CNkqvnI+QeY4Wo2dlef3+kWo9dfdoDjG/wR
	 OippQiABBwNrucWMz9N4DOLWOO1lFV89KZt5HdLwNBVXjVCzRvhr58HU5QeSMSq7L5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZjKADqb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3E5606A31F;
	Tue, 15 Dec 2026 12:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZjKADqb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7037F1F00936;
	Tue, 15 Dec 2026 12:37:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338258;
	bh=CZEyUBNidgcJFKADf9S+R5hk9qhHn0bM0eYwbFynIMs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=KZjKADqbaij+GunEXzfu5WvaBPEf1WZ9RRoWwy7tzFSF0azXgFmJmAZt84ServBhR
	 4CKO2jtLKovWvw/uRJdhYSgJjFFGikypWvelbDde2/wjZX8qUPzn/EWzXM8XMUwzup
	 cdHWnYgM3IaOhyYGtx6i9Yn36fgTvyGGCmr3q3jRo7oYQUFjKYBssW06Bpw5fsviiX
	 8LCqGh2o6h1dRcIqhMjf4x+HhVZxy7PbC5Di3lcXOvMoopeiYkyXvyP10PJ+y0+oun
	 tDrY4GdSkSq4EtHL6j4rEm3IvX9sY6r1anXQTExKgHdR5ddJrIjJZk3d1HtiXUgog+
	 QanOOtmNzUwbg==
From: Vinod Koul <vkoul@kernel.org>
To: Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Frank.Li@oss.nxp.com
Cc: imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>
In-Reply-To: <20261014145334.1449465-1-Frank.Li@oss.nxp.com>
References: <20261014145334.1449465-1-Frank.Li@oss.nxp.com>
Subject: Re: [PATCH 1/1] dmaengine: dmatest: use dmaengine_submit() and
 dmaengine_desc_set_callback()
Message-Id: <179733825601.276377.15763350699389987028.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:07:36 +0530
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3


On Wed, 14 Oct 2026 10:53:33 -0400, Frank.Li@oss.nxp.com wrote:
> Direct assignment to tx->callback and tx->callback_param bypasses the
> dmaengine descriptor API. Replace them with dmaengine_desc_set_callback()
> and replace the tx->tx_submit() call with dmaengine_submit(), which are
> the proper interfaces for dmaengine clients.
> 
> Prepare to make struct dma_async_tx_descriptor private.
> 
> [...]

Applied, thanks!

[1/1] dmaengine: dmatest: use dmaengine_submit() and dmaengine_desc_set_callback()
      commit: 8896baba84abffa384132b9ed9c1c000c35ea776

Best regards,
-- 
~Vinod


