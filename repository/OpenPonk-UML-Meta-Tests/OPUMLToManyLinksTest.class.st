"
I am a unit test class verifying the automatic synchronization behavior of OPUMLToManyLinks within a one-to-many relationship context.
"
Class {
	#name : 'OPUMLToManyLinksTest',
	#superclass : 'TestCase',
	#category : 'OpenPonk-UML-Meta-Tests-Models',
	#package : 'OpenPonk-UML-Meta-Tests',
	#tag : 'Models'
}

{ #category : 'tests' }
OPUMLToManyLinksTest >> testAdd [
	| book review |
	book := OPUMLTestBook new.
	review := OPUMLTestReview new.
	book reviews add: review.
	self assert: book reviews asArray equals: {review}.
	self assert: review book equals: book
]

{ #category : 'tests' }
OPUMLToManyLinksTest >> testAddDuplicateIsIdempotent [

	| book review added |
	book := OPUMLTestBook new.
	review := OPUMLTestReview new.
	book reviews add: review.
	added := book reviews add: review.
	self assert: added identicalTo: review.
	self assert: book reviews asArray equals: { review }.
	self assert: review book identicalTo: book
]

{ #category : 'tests' }
OPUMLToManyLinksTest >> testAddMove [
	| book book2 review |
	book := OPUMLTestBook new.
	book2 := OPUMLTestBook new.
	review := OPUMLTestReview new.
	book reviews add: review.
	book2 reviews add: review.
	self assert: book reviews asArray equals: #().
	self assert: book2 reviews asArray equals: {review}.
	self assert: review book equals: book2
]

{ #category : 'tests' }
OPUMLToManyLinksTest >> testAtFirstSecond [

	| book review1 review2 |
	book := OPUMLTestBook new.
	review1 := OPUMLTestReview new.
	review2 := OPUMLTestReview new.
	book reviews
		add: review1;
		add: review2.
	self assert: (book reviews at: 1) identicalTo: review1.
	self assert: (book reviews at: 2) identicalTo: review2.
	self assert: book reviews first identicalTo: review1.
	self assert: book reviews second identicalTo: review2
]

{ #category : 'tests' }
OPUMLToManyLinksTest >> testCopyDoesNotShareInternalCollection [
	| book links linksCopy |
	book := OPUMLTestBook new.
	links := book reviews.
	links add: OPUMLTestReview new.
	linksCopy := links copy.

	self deny: (links instVarNamed: #collection) == (linksCopy instVarNamed: #collection)
		description: 'Copied OPUMLToManyLinks must not share its internal collection instance'
]

{ #category : 'tests' }
OPUMLToManyLinksTest >> testCopyEmptyAndSpecies [

	| book review1 review2 emptyCopy selected |
	book := OPUMLTestBook new.
	review1 := OPUMLTestReview new.
	review2 := OPUMLTestReview new.
	book reviews
		add: review1;
		add: review2.
	emptyCopy := book reviews copyEmpty.
	self assert: emptyCopy class identicalTo: OrderedCollection.
	self assertEmpty: emptyCopy.
	self assert: book reviews species identicalTo: OrderedCollection.
	selected := book reviews select: [ :each | each == review2 ].
	self assert: selected class identicalTo: OrderedCollection.
	self assert: selected asArray equals: { review2 }
]

{ #category : 'tests' }
OPUMLToManyLinksTest >> testCreate [
	| book |
	book := OPUMLTestBook new.
	self assert: book reviews owner equals: book.
	self assert: book reviews oppositeSelector equals: #book:
]

{ #category : 'tests' }
OPUMLToManyLinksTest >> testLegacyThreeFieldStonDeserialization [

	| legacySton restored restoredReview extraReview |
	legacySton := 'OPUMLTestBook{#reviews:OPUMLToManyLinks{#owner:@1,#collection:OrderedCollection[OPUMLTestReview{#book:@1}],#oppositeSelector:#''book:''}}'.
	restored := STON fromString: legacySton.
	self assert: restored reviews class identicalTo: OPUMLToManyLinks.
	self assert: restored reviews owner identicalTo: restored.
	self assert: restored reviews oppositeSelector equals: #book:.
	self assert: restored reviews slotSelector equals: nil.
	self deny: restored reviews isComposite description: 'Legacy STON payload must default isComposite to false'.
	self deny: restored reviews isNamespaceMember description: 'Legacy STON payload must default isNamespaceMember to false'.
	self assert: restored reviews supersetSelectors equals: #(  ).
	self assert: restored reviews size equals: 1.
	restoredReview := restored reviews first.
	self assert: restoredReview book identicalTo: restored.
	extraReview := OPUMLTestReview new.
	restored reviews add: extraReview.
	self assert: extraReview book identicalTo: restored.
	restored reviews remove: restoredReview.
	self assert: restoredReview book equals: nil.
	self assert: restored reviews asArray equals: { extraReview }
]

{ #category : 'tests' }
OPUMLToManyLinksTest >> testNonNavigableLinkAddRemoveAndStonRoundtrip [

	| owner child1 child2 links ston restored |
	owner := OPUMLTestCompositeElement new.
	child1 := OPUMLTestCompositeElement new.
	child2 := OPUMLTestCompositeElement new.
	links := (OPUMLToManyLinks on: owner)
		         slotSelector: #packagedElements;
		         beComposite;
		         beNamespaceMember;
		         supersetSelectors: #( #ownedElements );
		         yourself.
	self assert: links oppositeSelector equals: nil.
	self assert: links slotSelector equals: #packagedElements.
	self assert: links isComposite description: 'beComposite must set isComposite to true'.
	self assert: links isNamespaceMember description: 'beNamespaceMember must set isNamespaceMember to true'.
	self assert: links supersetSelectors equals: #( #ownedElements ).
	ston := STON toString: links.
	restored := STON fromString: ston.
	self assert: restored oppositeSelector equals: nil.
	self assert: restored slotSelector equals: #packagedElements.
	self assert: restored isComposite description: 'STON roundtrip must preserve isComposite'.
	self assert: restored isNamespaceMember description: 'STON roundtrip must preserve isNamespaceMember'.
	self assert: restored supersetSelectors equals: #( #ownedElements ).
	links := (OPUMLToManyLinks on: owner)
		         slotSelector: #packagedElements;
		         beComposite;
		         beNamespaceMember;
		         yourself.
	links
		add: child1;
		add: child2.
	self assert: links asArray equals: {
			child1.
			child2 }.
	self assert: child1 compositeOwner identicalTo: owner.
	self assert: child1 compositeOwnerProperty equals: #packagedElements.
	self
		assert: child1 compositeOwnerIsNamespaceMember
		description: 'Namespace-member composite slot must mark child as namespace member'.
	links remove: child1.
	self assert: links asArray equals: { child2 }.
	self assert: child1 compositeOwner equals: nil.
	self assert: child1 compositeOwnerProperty equals: nil.
	self deny: child1 compositeOwnerIsNamespaceMember description: 'Detached child must clear compositeOwnerIsNamespaceMember'
]

{ #category : 'tests' }
OPUMLToManyLinksTest >> testRemove [
	| book review |
	book := OPUMLTestBook new.
	review := OPUMLTestReview new.
	book reviews add: review.
	self assert: book reviews asArray equals: {review}.
	book reviews remove: review.
	self assert: book reviews asArray equals: #().
	self assert: review book equals: nil
]

{ #category : 'tests' }
OPUMLToManyLinksTest >> testRemoveAbsent [

	| book review result |
	book := OPUMLTestBook new.
	review := OPUMLTestReview new.
	result := book reviews remove: review ifAbsent: [ #missing ].
	self assert: result equals: #missing.
	self assertEmpty: book reviews
]

{ #category : 'tests' }
OPUMLToManyLinksTest >> testRemoveAll [

	| book review1 review2 |
	book := OPUMLTestBook new.
	review1 := OPUMLTestReview new.
	review2 := OPUMLTestReview new.
	book reviews
		add: review1;
		add: review2.
	self assert: book reviews asArray equals: { 
			review1.
			review2 }.
	book reviews removeAll.
	self assert: book reviews asArray equals: #(  ).
	self assert: review1 book equals: nil.
	self assert: review2 book equals: nil
]

{ #category : 'tests' }
OPUMLToManyLinksTest >> testRemoveNil [

	| book review result |
	book := OPUMLTestBook new.
	review := OPUMLTestReview new.
	book reviews add: review.
	result := book reviews remove: nil ifAbsent: [ #missing ].
	self assert: result identicalTo: book reviews.
	self assert: book reviews asArray equals: { review }
]

{ #category : 'tests' }
OPUMLToManyLinksTest >> testRemoveReturnsRemovedObject [

	| book review removed |
	book := OPUMLTestBook new.
	review := OPUMLTestReview new.
	book reviews add: review.
	removed := book reviews remove: review.
	self assert: removed identicalTo: review
]

{ #category : 'tests' }
OPUMLToManyLinksTest >> testReplaceAllWithReordersDeduplicatesAndDiffs [

	| book review1 review2 review3 |
	book := OPUMLTestBook new.
	review1 := OPUMLTestReview new.
	review2 := OPUMLTestReview new.
	review3 := OPUMLTestReview new.
	book reviews
		add: review1;
		add: review2.
	book reviews replaceAllWith: {
			review2.
			review1.
			review2 }.
	self assert: book reviews asArray equals: {
			review2.
			review1 }.
	self assert: review1 book identicalTo: book.
	self assert: review2 book identicalTo: book.
	book reviews replaceAllWith: book reviews.
	self assert: book reviews asArray equals: {
			review2.
			review1 }.
	book reviews replaceAllWith: {
			review3.
			review1 }.
	self assert: book reviews asArray equals: {
			review3.
			review1 }.
	self assert: review2 book equals: nil.
	self assert: review3 book identicalTo: book.
	self assert: review1 book identicalTo: book.
	book reviews replaceAllWith: #(  ).
	self assertEmpty: book reviews.
	self assert: review1 book equals: nil.
	self assert: review3 book equals: nil
]

{ #category : 'tests' }
OPUMLToManyLinksTest >> testReset [
	| book review review2 |
	book := OPUMLTestBook new.
	review := OPUMLTestReview new.
	review2 := OPUMLTestReview new.
	book reviews add: review.
	self assert: book reviews asArray equals: {review}.
	book reviews: {review2}.
	self assert: book reviews asArray equals: {review2}.
	self assert: review book equals: nil.
	self assert: review2 book equals: book
]

{ #category : 'tests' }
OPUMLToManyLinksTest >> testStonRoundtrip [

	| book review ston restored restoredReview extraReview |
	book := OPUMLTestBook new.
	review := OPUMLTestReview new.
	book reviews add: review.
	ston := STON toString: book.
	restored := STON fromString: ston.
	self assert: restored reviews class identicalTo: OPUMLToManyLinks.
	self assert: restored reviews owner identicalTo: restored.
	self assert: restored reviews oppositeSelector equals: #book:.
	self assert: restored reviews size equals: 1.
	restoredReview := restored reviews first.
	self assert: restoredReview book identicalTo: restored.
	extraReview := OPUMLTestReview new.
	restored reviews add: extraReview.
	self assert: extraReview book identicalTo: restored.
	restored reviews remove: restoredReview.
	self assert: restoredReview book equals: nil.
	self assert: restored reviews asArray equals: { extraReview }
]

{ #category : 'tests' }
OPUMLToManyLinksTest >> testUncheckedRemoveAbsentIsNoOp [

	| book review1 review2 |
	book := OPUMLTestBook new.
	review1 := OPUMLTestReview new.
	review2 := OPUMLTestReview new.
	book reviews add: review1.
	book reviews uncheckedRemove: review2.
	self assert: book reviews asArray equals: { review1 }.
	self assert: review1 book identicalTo: book
]
