Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762181;
	b=4j04mcWf+JhndnjhPjamDcxTmII+5Fqbw0POgbNR1L7ZAqFEI2q6SKVvXYAfXM2JwskN
	 xUPpxXvASlpz86WIl2M9zXkaFvfro6Ig92av73YaLLmh8iy2oNrxmCf2kODuv20IYvwfd
	 SKg5xaJDBqA6oo1T2V+TXmrHRhkLgD2eMLmfCVxSf9jTThL8GrZxhmB3xr6dtIJer+Dbt
	 l6KgP+D0Sn4MOSSOPgzuSVZpQv5mJGvigwh1vU0UqXAZGhIGMKW9W14/MG3Bkbb+j2y4D
	 P9Z6DsRC6eRcIzgIheHgeH6MShJaYrUtfbKpByka5dVWdPg0LfhSnd+HOYfVxtqEDTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762181;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rTwgn+1nUTRu4pT9akXFCbc03mnMTv+PCk/1X34i+Y0=;
	b=y26VnBvHtPhsLdDnByzfNWQOU+OobSlyIvffAfWSZzrhmm4i0VF/PKB6XguIedlMPy8T
	 E2r4aKNYaZvmUzuUu8HlyiLv0wsrmxS47+qbbawHw7y+ofzRC2dy+a5iAs0MlsSI1bxTf
	 2LoMXwsQcFPcFn0KTPGUL7hr7hIeDI6ZBNPKY/e+ZCCvA+wBHbvBZ0ViRvw/n28awndDf
	 NDYWTCPb6dA0ffr7mZk6go5Iw4lQkZglL5tScCZEJnodO8p1I4eF9+gr8JnSVInLyNbnc
	 lhqEbRcQh8Ih1ZalQZ98r6TE9gZTOP1UZf86TEG7dNpz1ySJnrmxI+qsHWEW3/lhJew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=SoitQekr;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A27606A31A;
	Sun, 20 Dec 2026 10:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=SoitQekr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797762287;
	bh=rTwgn+1nUTRu4pT9akXFCbc03mnMTv+PCk/1X34i+Y0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=SoitQekratTr2J5LrzvMdysRj8pn6v1rGwtOXJJaXaNMcfqNiGlqqtp3QAwZYql5R
	 DVltI8Oh7F2UPi4H5MDhqExiwXT+3cG8P2ZvitbXm6/c7h9gWANCbehCat1Nmo786V
	 Gminy6s9lBSIZPb7vlz4qqvqHDARh88SwE4o7coJ9lNcVa1oAN//3rWOgOatT9P7Im
	 /3aEe0amE3g4FWLsc2kPRbnTww9kmF04cyQiMVKNGCl6y3IHfZYdvHEA9i+MhXLqWX
	 5caicl7C8MD2vv+NwKcQItOJBeGrdlQYeyixSvpepLxaYKBoRtAEbiEMYfJEq6yyll
	 ocFs8vAHJaUFg==
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: jperlow@gmail.com
Cc: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robin.murphy@arm.com,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 00/15] dmaengine: arm-dma350: Add slave support and Sky1 integration
Date: Sun, 20 Dec 2026 18:22:44 +0800
Message-ID: <20261220102244.3010807-1-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216022833.40099-1-jperlow@gmail.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com> <20261216022833.40099-1-jperlow@gmail.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jason,

Thanks for trying the series on your Orion O6 and for following our
upstream work.

The current series targets Device Tree platforms. ACPI support is not
currently planned, so the lack of binding to the ACPI-enumerated devices
on your O6 is expected.

Regarding the DMA address windows, the earlier DTS patches describe the
DMA-visible RAM and peripheral address ranges using dma-ranges on the
parent bus:

- Sky1 FCH DMA-350 DTS patch:
  https://lore.kernel.org/all/20261106013453.1134239-6-Jelly.Jia@cixtech.com/
- Sky1 AUDSS DMA-350 DTS patch:
  https://lore.kernel.org/all/20261106013520.1134450-6-Jelly.Jia@cixtech.com/

These provide references for the address translations, but do not provide
ACPI support for the O6.

Thanks again for your interest and feedback.

Best regards,
Jelly
