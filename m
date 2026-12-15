Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338297;
	b=zYFsxEbYq97ql6zmhsSTnuJa1i503z2DTzalg3njHY2sXRITAgXhENROvgTHkTHUqhbh
	 su663CmnSPD1T0LaEe3YY6Y9M+tKq2bYfwGtYhziyaZgGm2H1UqRIByym/syLLC0q4yiC
	 D6rFkksb5hhjrxVT7fQ8OUDVQpkhgnbo43lH/hoiZk1oBbnFN7Ec7oWlQ6ZZUUEybl2Qb
	 fB99AWZSWx1AX+WBZBZR7BfRF+YGqPRTqri6P8FRs33VZvDWfiATL0G8eZq53blDZPd9G
	 x1M4KWIe4SGZV0/x+Fp9nG48CgeauhUWmF3Zl41AjuKymsctlZyYnN7uZPbSX2xzUlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338297;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=MxNngMesuYvPGs2g5Nd5HRls0MRRfJh6OPdPwRgHJt4=;
	b=1rT8dZZTU4S3btr0Jj5uDCnkveZPeojslZKq2AliVRxKYRA4jUwVArGMAc4MB5kJ5JXU
	 EarvdOCeiMjxJTmfiQzUlf6upZdHdVEHDw96d/pHOiNnWZk3MTk28bJvu7FUBfZSvny47
	 lL6X+egyKdBA/bhgfqMpoFTwLSsftxhZYeVrcK/0LAdVBwWO0VFDi14litCO3OiYJAUG+
	 TPnxZmUSTMXJXVk612kZzUd2vMMYCMnm70ZL2Iko7+ZqE31O7Ky9+PwVjfs8SNju761eC
	 48P8Rt4qAURVEataIxz4aFgSS7QtG7hAQ9VsYtPm6ihS1Vu6SH/zsbHvHYl4tMDeVwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jmk6m8PC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CEA606A32C;
	Tue, 15 Dec 2026 12:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jmk6m8PC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B5A71F01569;
	Tue, 15 Dec 2026 12:38:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338296;
	bh=MxNngMesuYvPGs2g5Nd5HRls0MRRfJh6OPdPwRgHJt4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Jmk6m8PCF5Zar7ZjJuQAJNPJTWx12jUWGnKfDesya/l7Wlhobf7QtxPe/3zo56Bo0
	 xvALP+FQoeUEQ0AE3f2owRyEHMCJwwKxjHfix/PkVLL8GFINXtV+kedQMFQiQein/K
	 837dQ6zFxEob6FMLCu96UmXtaaJ5DY6Nbyb9j9kZddsyYPZ+YujArjamjTA7OWwEWa
	 ZIXEGsxue3fIBVNzYAWv2m3Z1J7mJ0XLeIQUeVDi/pEP35TdY9EnK6UvbGCGdgn1wm
	 KwdO5R1lpX0+2QefUSPijJ0gs1LOzM6hPJXsAI6oq2vzoWrp2nr4CCpYlOrmz4AIQj
	 Hyqg2DysJO9SA==
From: Vinod Koul <vkoul@kernel.org>
To: dmaengine@vger.kernel.org, David Yang <mmyangfl@gmail.com>
Cc: Frank Li <Frank.Li@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261106072602.77560-1-mmyangfl@gmail.com>
References: <20261106072602.77560-1-mmyangfl@gmail.com>
Subject: Re: [PATCH v2 0/2] dmaengine: pl08x: Support the Hi3798MV100 PL080
 variant
Message-Id: <179733829480.276377.7782206574273998147.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:08:14 +0530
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


On Fri, 06 Nov 2026 15:25:57 +0800, David Yang wrote:
> Hi3798MV100 (HiSilicon HiSTB) carries a PL080-class DMAC. The block
> reports 0x0a141080 -- the ID reserved for Samsung's PL080S -- while its
> register map is plain PL080 and the instance has 4 channels instead of
> the 8 the plain PL080 entry claims.
> 
> Set the DT node to arm,primecell-periphid = <0x00041080> and
> dma-channels = <4>, and apply the two patches to add that support.
> 
> [...]

Applied, thanks!

[1/2] dmaengine: pl08x: Release the reset before reading registers
      commit: 4908610e4050d0cdcc321ca54c4b0433355aed65
[2/2] dmaengine: pl08x: Use the channel count from the device tree
      commit: 092ea5b4b3653c58d8e66ca4097c3f213b8ead40

Best regards,
-- 
~Vinod


