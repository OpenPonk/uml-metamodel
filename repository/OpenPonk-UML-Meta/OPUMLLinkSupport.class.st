"
Stateless helper encapsulating UML 2.5 concrete-to-concrete subset propagation, polymorphic subset cascade, and single-owner composite containment auto-detachment shared by multi-valued and single-valued link wrappers.
"
Class {
	#name : 'OPUMLLinkSupport',
	#superclass : 'Object',
	#category : 'OpenPonk-UML-Meta-Models',
	#package : 'OpenPonk-UML-Meta',
	#tag : 'Models'
}

{ #category : 'composite ownership' }
OPUMLLinkSupport class >> attachComposite: aChild toOwner: anOwner slot: aSlotSelector isNamespaceMember: aBoolean [

	| oldOwner oldSlot |
	oldOwner := aChild compositeOwner.
	oldSlot := aChild compositeOwnerProperty.
	oldOwner ifNotNil: [
			oldOwner == anOwner ifTrue: [
					(oldSlot == aSlotSelector or: [ self isSlot: aSlotSelector transitiveSubsetOf: oldSlot on: anOwner ]) ifTrue: [ ^ self ].
					(self isSlot: oldSlot transitiveSubsetOf: aSlotSelector on: anOwner) ifTrue: [
							aChild
								basicSetCompositeOwner: anOwner
								property: aSlotSelector
								isNamespaceMember: (aChild compositeOwnerIsNamespaceMember or: [ aBoolean ]).
							^ self ].
					(self
						 hasCommonSubsetOf: oldSlot
						 and: aSlotSelector
						 on: anOwner
						 containing: aChild) ifTrue: [ ^ self ] ].
			self detach: aChild fromOwner: oldOwner slot: oldSlot ].
	aChild basicSetCompositeOwner: anOwner property: aSlotSelector isNamespaceMember: aBoolean
]

{ #category : 'subsetting' }
OPUMLLinkSupport class >> cascadeRemove: aChild on: anOwner fromSlot: aSlotSelector [

	aSlotSelector ifNil: [ ^ self ].
	(anOwner subsetSelectorsFor: aSlotSelector) do: [ :subsetSelector | self detach: aChild fromOwner: anOwner slot: subsetSelector ]
]

{ #category : 'private' }
OPUMLLinkSupport class >> detach: aChild fromOwner: anOwner slot: aSlotSelector [

	aSlotSelector numArgs = 1
		ifTrue: [ (anOwner perform: aSlotSelector allButLast asSymbol) == aChild ifTrue: [ anOwner perform: aSlotSelector with: nil ] ]
		ifFalse: [ (anOwner perform: aSlotSelector) remove: aChild ifAbsent: [ ] ]
]

{ #category : 'composite ownership' }
OPUMLLinkSupport class >> detachComposite: aChild fromOwner: anOwner slot: aSlotSelector [

	(aChild compositeOwner == anOwner and: [ aChild compositeOwnerProperty == aSlotSelector ]) ifTrue: [
		aChild basicSetCompositeOwner: nil property: nil isNamespaceMember: false ]
]

{ #category : 'private' }
OPUMLLinkSupport class >> hasCommonSubsetOf: aFirstSlot and: aSecondSlot on: anOwner containing: aChild [

	| firstSubsets |
	firstSubsets := self transitiveSubsetSelectorsOf: aFirstSlot on: anOwner.
	firstSubsets isEmpty ifTrue: [ ^ false ].
	^ (self transitiveSubsetSelectorsOf: aSecondSlot on: anOwner) anySatisfy: [ :each |
		  (firstSubsets includes: each) and: [ self owner: anOwner slot: each includes: aChild ] ]
]

{ #category : 'private' }
OPUMLLinkSupport class >> isSlot: aCandidateSelector transitiveSubsetOf: aSupersetSelector on: anOwner [

	^ (self transitiveSubsetSelectorsOf: aSupersetSelector on: anOwner) includes: aCandidateSelector
]

{ #category : 'private' }
OPUMLLinkSupport class >> owner: anOwner slot: aSlotSelector includes: aChild [

	^ aSlotSelector numArgs = 1
		  ifTrue: [ (anOwner perform: aSlotSelector allButLast asSymbol) == aChild ]
		  ifFalse: [ (anOwner perform: aSlotSelector) includes: aChild ]
]

{ #category : 'subsetting' }
OPUMLLinkSupport class >> propagateAdd: aChild on: anOwner toSupersets: aSupersetSelectors [

	aSupersetSelectors do: [ :supersetSelector |
			supersetSelector numArgs = 1
				ifTrue: [
				(anOwner perform: supersetSelector allButLast asSymbol) == aChild ifFalse: [ anOwner perform: supersetSelector with: aChild ] ]
				ifFalse: [ (anOwner perform: supersetSelector) add: aChild ] ]
]

{ #category : 'private' }
OPUMLLinkSupport class >> transitiveSubsetSelectorsOf: aSlotSelector on: anOwner [

	| direct visited queue |
	direct := anOwner subsetSelectorsFor: aSlotSelector.
	direct isEmpty ifTrue: [ ^ #(  ) ].
	visited := IdentitySet withAll: direct.
	queue := OrderedCollection withAll: direct.
	[ queue isNotEmpty ] whileTrue: [
			| current |
			current := queue removeFirst.
			(anOwner subsetSelectorsFor: current) do: [ :each |
					(visited includes: each) ifFalse: [
							visited add: each.
							queue add: each ] ] ].
	^ visited
]
