Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028119;
	b=Rc7VClUnHapzlR2k9w/Ju+wL/I3uGSQsZdB5f66HWQuwTVirlR4psqvxRNNmcL0d4G43
	 sOKLKBVo6q1tUZ+7P9fYJYvRgrQoAWnAAePsZdwv/MNPCZFSrEOcgTqhwoH+IjX04vraJ
	 TvW6qd9xBOJkNopqv0Gc7r6M4xRxa4lNEa5EeUyX+X8a4lb2+7KdKRhz/wZxg1CZpdWTh
	 mTiUfPESMAxdonRu7eRyc/mD2paQsET7a4NH7JALHN62dHhKjK0IXWD+n7BD1XoEl6BUu
	 hT/pew0LgxXWiLBFkqzlunObMlC7YE0k0lKrDDRLUlMiQMmOKxilsDfY8laEum8Yl8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028119;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=QgTElvRIT52mHKzuzbnGgckqPTQWT87ruiGuffaQWiY=;
	b=nSLitwE7yYGIuRoZqGEvaJs3cp5A2TWL4tWTYi1hRaqFLVsE6qSVzWY3L7oLffSu4bgd
	 tFk0SQv4nWmVuVaKJNRBQP5wEwwIflzTHn9QofM3T/OLGvuYzQ1uH4CLBRdCQ3dj446S2
	 er1N99cAt4tDfsZZrYvnZcYMTr/38ZAQPXQAClpDmfpdrZTXJpGEP8noGNJ8OXqrPPk+b
	 MwqnHZwoE0VovRMg8mYfFwdlewa/3zR7zQSGyNgnBtD++74RenyBy4UxOGcQmWe2oyA+M
	 HpVEIlE0HyeycqZdUC1dks4NkbrqnuBNqLimf3g7TbmAYMZb2RfKKIfZ6FkujuqFbCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DFB4aWfh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 891DD606A31C
	for <dmaengine@vger.kernel.org>; Mon, 30 Nov 2026 08:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DFB4aWfh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 214DD1F00897;
	Mon, 30 Nov 2026 08:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028119;
	bh=QgTElvRIT52mHKzuzbnGgckqPTQWT87ruiGuffaQWiY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DFB4aWfhk6lwImc0FW/iXdfZ+0jeGXsVglT7VyfRXB+KuhFU0nR8VFEFeCw1VArEb
	 HE1x409duP1xVzNpdBhGqhpvaWlpWx+IrXtFLqDKZ/8jw508IQ3vwhlbiscsLEaDDv
	 ZTdAPp7WIl7//II8cM1AyLywpQ7lBRIDkAafKnbbbNxuFyxRNZeqZTvit+MCHv5j7e
	 CYVjuNTd7Uyxc7smtO9ZNJy9zGS2Pr6o2vVdNnN7K155m6f1B3uK1nOPPf7GJCTtP8
	 JorHhMfrvB8aJfXKhlhifH/naV2ZMO07Vkz0DRKG/vqTkSYKWRgdED8//Klg8sBlLa
	 QersDCPBFlsqg==
Message-ID: <125b3c23-5182-4719-bb7b-ef593f18c282@kernel.org>
Date: Mon, 30 Nov 2026 09:41:54 +0100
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
Subject: Re: [PATCH 0/8] riscv: defconfig: refresh with savedefconfig
To: Guodong Xu <guodong.xu@oss.qualcomm.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>,
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Guo Ren <guoren@kernel.org>,
 linux-riscv@lists.infradead.org, dmaengine@vger.kernel.org,
 Guodong Xu <guodong.xu@linux.dev>
References: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
Content-Language: en-US
From: "Vincent Mailhol (Arm)" <mailhol@kernel.org>
In-Reply-To: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 13:40, Guodong Xu wrote:
> While bringing the RISC-V defconfig back in line with what
> 'make savedefconfig' writes, I found several entries that need more
> than a move. This series is for that work. It is grouped by them:
> 
> 1) Patches 1 and 2: entries without effect, the legacy netfilter
>    options and NFS_V4_1. Vincent Mailhol posted both removals in March
>    as part of a treewide cleanup [1], and Paul Walmsley acked them for
>    arch/riscv. Krzysztof Kozlowski asked for the series to be split per
>    architecture [2]; it was not posted again, and Vincent has since
>    said that anyone may pick up or rework its patches [3]. arm64 has
>    dropped both since: the netfilter entries through Krzysztof's
>    series [4], NFS_V4_1 through a patch in the soc tree, branch
>    soc/defconfig [5]. These two patches are the RISC-V part, each the
>    arch/riscv hunk Paul acked, with his Acked-by carried over. They
>    also carry Vincent's Co-developed-by and Signed-off-by from the
>    originals, under a new commit message. Vincent, please say so if
>    you would rather not have your tags on them.

No problem on my side. Thanks for picking up my patches! I just sent my
acked-by on those two patches.


Yours sincerely,
Vincent Mailhol

