Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649719;
	b=4fK694Y93D/+mDAV4bm6BI0+IVAntVgQEc+s5o5Zvy/EMa8A0/bp0rR8JYdqtGaSUCzB
	 lz1D4QurzMHqYbUT7VWubQu/YvpKgVdvpiYAvd2fDDWUNpsdYxXtM4+l0eog0KL51XyXs
	 k++oSuiX4Zb7DQir5l5l/EuWRobWrfN4NDyc0VB/kgUgr/oqJWKKOqFcuvzmbiIdTEMft
	 xz7zituDcl0v6n8Hgx8TrBTt08f+y4UNNn5ExTn502Af1+Y1kKQLuMs/+XVL5t5BatRap
	 dQHAXLma77Tf6/DCDtpfL18xVBDDSGeOQpAUOyEUO43q9Kr7XMmbORDKKi2GqQO9QOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649719;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4JyqYsCM+UU6kwayt6QFmKUUHGOtdPsrfJ+TCSxN8OA=;
	b=c58oJIKBqdYBAkk1jheBPgYRa3134mQHMIBq5e7/4LxoStm1FIbOkcr/3vHLKpOY/rT+
	 nky69R7uA/9ZU5PSMTBHpCYS8Wyo8J7fg3FETv2yql1iOgGIse18mIM/5SjuV+W6ArHhd
	 w2afLLfZeiRLAhnS44yZJwzvekYEur6yPE/iho+4NJa+nCsTMrpIEElQe8Dy64afYs90k
	 zU72OZVUHxPsSN1L59OHW/wJFm5rcVplTPwPqkPp8JQmpycdGiTEENmXNViKof7G0uJ+2
	 8cNvNNnPOmJiNHXdHc9p12XJUr8Tzir0o8wugBc+9uYOWeoA8YgWD+JSIxnXiDGi3Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nz8hAH/k";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E91A606A31F;
	Wed, 30 Dec 2026 16:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nz8hAH/k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4051D1F000C2;
	Wed, 30 Dec 2026 16:55:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798649719;
	bh=4JyqYsCM+UU6kwayt6QFmKUUHGOtdPsrfJ+TCSxN8OA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nz8hAH/ktyV0s//BZZpVob4tLJpr+8VB1V2LAdMVHq5TOtASYDuM9kgWxlLD/rQcU
	 Fb1jQQ6QZMV+4KeS2M/99/wK7VgdeA3z792J9BGOI7yqIxvD7G3Fj8xwU8l36GL0+v
	 UyB8rQmR1G05ikBmsAAiqXhkMv3z/WA5nC1J/k3NnjlVesUHZTuokzhX9sKirD/wtz
	 IeXJIBBXaLfI2tELN60B1e3ToS/m3Txgrv7EaFBYmx1Sfbz6T3CI4fUiws+7lK/VrI
	 O/HZ7vu6lOzzRdGh7BEjqoGPZCor1bKGi0KR+HE5Q1A/LZEXf4aGB2wo9REixwUSzk
	 efe03Pb6HKcCw==
Date: Wed, 30 Dec 2026 22:25:14 +0530
From: Vinod Koul <vkoul@kernel.org>
To: Allen Pais <allen.lkml@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, Arnd Bergmann <arnd@arndb.de>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Linus Walleij <linusw@kernel.org>,
	Logan Gunthorpe <logang@deltatee.com>,
	Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>,
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 00/29] dmaengine: migrate channel tasklets to WQ_BH
Message-ID: <azU3cth5U59YC53U@parshuram>
References: <cover.1798555165.git.allen.lkml@gmail.com>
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
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>


Hi Allen,

On 29-12-26, 07:03, Allen Pais wrote:
> Hi Vinod, Frank and Arnd,
> 
> I know the merge window is open; this is for after -rc1, posted now so
> the review can start.

I was about to ask for a rebase and fixes. Thanks for sending it. There
are still some low issues reported, we can fix them in the cycle.

I have pushed them to topic/tasklet_removal. Let the test bots run on it
and if all is good, I will rebase on rc1 on monday and move to next.

Thanks for taking care of this task

-- 
~Vinod
