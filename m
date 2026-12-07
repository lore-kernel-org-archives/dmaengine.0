Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796604600;
	b=S9/Q6DAFpWdFJYhC8NL4Zuxl4xMvS/C2FJxbAAQqm4M8lD7vfQqU6pkglShqLvBBe94i
	 QjxkMNUXkd5vBC3LYf1YWPZw4MXpcIQzsl1vjdefC25Z8RurIcfVidcYqY7FHd+dTvcfS
	 GvoPNhnkObVt0l53OB4r6yxcNUxYmpqtYIP2fJ7Sq3ayK8PEOumCErjLwXnTcJv61HZgj
	 xAchEmM2moW9qCwfiC5dlOMsDmG46rXyNsnjxwnGhvPolmqpX7pAwU5MhA2mc9XF1UyZa
	 XduJn/eQwMeOk2aoWuQqM473XPR9fuBNOHnng8vS+NRzEUfIvXJ0N2Thekpd26OYfSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796604600;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IifqsWfNOnENjh30oVY3+Li/3wfIc9EWej6HOcVMnJw=;
	b=qxqKoMPk+bz4q8FMl3WXLhKnaXDslbmO0nHU3I3td8E0Pp0tllVAKgY3nzRATyXp7QoM
	 XChhaArClev1H8ENh9iShyoTYQqosO1JC5D7FQWkwViGCPI0Ow8XWt45IRgbmrTcjLxQg
	 Rw+cX7sRN31KD3YyOgNtjIYD5glVnDwJXuQDLyCh3dFmey9Ylugjurp+cnpDWb8gK0Pvp
	 i1oWrGgSpPc+FCBYq7t4yAIFmBHItYFlSaLmQWWyTHQdvZAqS8BHf69fKO5WVpPnDXFnO
	 jwSl1WkI3VzM3ZCJb4+/Ft5dtijUFwPQfXw+g9ykiTAbIQf3LF+BJ180eVe7hJFQtIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bfvXHTm3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE0C606A31F;
	Mon,  7 Dec 2026 00:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bfvXHTm3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20D401F00936;
	Mon,  7 Dec 2026 00:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796604599;
	bh=IifqsWfNOnENjh30oVY3+Li/3wfIc9EWej6HOcVMnJw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bfvXHTm3be/h2N0BmII9OhTN2qXLt9ChmC02kJz0nPSg6kPufl4mICufoPiWWZOKS
	 EnuQIgDhGq0mlEasiTUqWhPE1FrqeUIUgi0XwXjSF2rxAg+1br2auOosZ7eZRchtxz
	 r7uTey5xlSCVzeGbjHZ0AZqnmW6oCzWY9tVRx61o=
Date: Mon, 7 Dec 2026 09:49:57 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ian Rogers <irogers@google.com>
Cc: Vinod Koul <vkoul@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dmaengine: ioatdma: Wait for kobject release in
 ioat_ktype
Message-ID: <2026120717-talon-wildfowl-0bbb@gregkh>
References: <20261206172157.3910122-1-irogers@google.com>
 <2026120729-grooving-gesture-e2b1@gregkh>
 <20261207003416.550115-1-irogers@google.com>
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
In-Reply-To: <20261207003416.550115-1-irogers@google.com>

On Sun, Dec 06, 2026 at 04:34:16PM -0800, Ian Rogers wrote:
> Hi Greg,
> 
> Fair point -- I should not have sent untested completion-based kobject
> teardown patches, and you're right about the module-unload race after
> complete() as well as the overly wordy changelogs.
> 
> I'm withdrawing this and the other completion-based kobj_type::release
> patches and will leave the FIXME comments in place until they can be
> properly reworked without completions and tested after v7.5-rc1.

Again, no context?

I went back and looked.  Please send "Do not apply this patch" emails to
all of the patches you sent based on this pattern.

Even better, fix them to work properly after testing :)

thanks,

greg k-h
