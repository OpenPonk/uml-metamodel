"
I am a specialized collection that manages a synchronized bidirectional relationship to multiple UML objects. I automatically reflect additions or removals in the opposite reference slot on the target object.
"
Class {
	#name : 'OPUMLToManyLinks',
	#superclass : 'Collection',
	#instVars : [
		'owner',
		'collection',
		'oppositeSelector',
		'slotSelector',
		'isComposite',
		'isNamespaceMember',
		'supersetSelectors'
	],
	#category : 'OpenPonk-UML-Meta-Models',
	#package : 'OpenPonk-UML-Meta',
	#tag : 'Models'
}

{ #category : 'instance creation' }
OPUMLToManyLinks class >> fromSton: stonReader [

	^ self new
		  fromSton: stonReader;
		  yourself
]

{ #category : 'instance creation' }
OPUMLToManyLinks class >> on: anObject [

	^ self on: anObject opposite: nil
]

{ #category : 'instance creation' }
OPUMLToManyLinks class >> on: anObject opposite: aSelector [
	^ self new setOwner: anObject opposite: aSelector
]

{ #category : 'adding' }
OPUMLToManyLinks >> add: aNewObject [
	(self isUnique and: [ self includes: aNewObject ])
		ifTrue: [ ^ aNewObject ].
	self uncheckedAdd: aNewObject.
	self addOppositeTo: aNewObject.
	^ aNewObject
]

{ #category : 'adding' }
OPUMLToManyLinks >> addOppositeTo: anObject [

	oppositeSelector ifNil: [ ^ self ].
	anObject perform: oppositeSelector with: owner
]

{ #category : 'accessing' }
OPUMLToManyLinks >> at: anInteger [
	^ collection at: anInteger
]

{ #category : 'configuring' }
OPUMLToManyLinks >> beComposite [

	isComposite := true
]

{ #category : 'configuring' }
OPUMLToManyLinks >> beNamespaceMember [

	isNamespaceMember := true
]

{ #category : 'copying' }
OPUMLToManyLinks >> copyEmpty [
	^ collection copyEmpty 
]

{ #category : 'enumerating' }
OPUMLToManyLinks >> do: aBlock [
	collection do: aBlock
	
]

{ #category : 'copying' }
OPUMLToManyLinks >> first [
	^ collection first
]

{ #category : 'testing' }
OPUMLToManyLinks >> includes: anObject [
	^ collection includes: anObject
]

{ #category : 'initialization' }
OPUMLToManyLinks >> initialize [

	super initialize.
	collection := OrderedCollection new.
	isComposite := false.
	isNamespaceMember := false.
	supersetSelectors := #(  )
]

{ #category : 'testing' }
OPUMLToManyLinks >> isComposite [

	^ isComposite
]

{ #category : 'testing' }
OPUMLToManyLinks >> isNamespaceMember [

	^ isNamespaceMember
]

{ #category : 'testing' }
OPUMLToManyLinks >> isUnique [
	^ true
]

{ #category : 'accessing' }
OPUMLToManyLinks >> oppositeSelector [
	^ oppositeSelector
]

{ #category : 'accessing' }
OPUMLToManyLinks >> owner [
	^ owner
]

{ #category : 'private' }
OPUMLToManyLinks >> postAdd: anObject [

	OPUMLLinkSupport propagateAdd: anObject on: owner toSupersets: supersetSelectors.
	self isComposite ifTrue: [
			OPUMLLinkSupport
				attachComposite: anObject
				toOwner: owner
				slot: slotSelector
				isNamespaceMember: self isNamespaceMember ]
]

{ #category : 'copying' }
OPUMLToManyLinks >> postCopy [
	super postCopy.
	collection := collection copy
]

{ #category : 'private' }
OPUMLToManyLinks >> postRemove: anObject [

	self isComposite ifTrue: [ OPUMLLinkSupport detachComposite: anObject fromOwner: owner slot: slotSelector ].
	OPUMLLinkSupport cascadeRemove: anObject on: owner fromSlot: slotSelector
]

{ #category : 'removing' }
OPUMLToManyLinks >> remove: oldObject ifAbsent: anExceptionBlock [

	oldObject ifNil: [ "there is some oddity when instantiating metamodel" ^ self ].
	(collection includes: oldObject) ifFalse: [ ^ anExceptionBlock value ].
	self uncheckedRemove: oldObject.
	self removeOppositeFrom: oldObject.
	^ oldObject
]

{ #category : 'removing' }
OPUMLToManyLinks >> removeAll [

	(OrderedCollection withAll: collection) do: [ :each | 
		self remove: each ]
]

{ #category : 'adding' }
OPUMLToManyLinks >> removeOppositeFrom: anObject [

	oppositeSelector ifNil: [ ^ self ].
	anObject perform: oppositeSelector with: nil
]

{ #category : 'removing' }
OPUMLToManyLinks >> replaceAllWith: aCollection [

	| desired |
	desired := OrderedCollection new: aCollection size.
	aCollection do: [ :each | desired addIfNotPresent: each ].
	collection copy reject: [ :each | desired includes: each ] thenDo: [ :each | self remove: each ].
	desired reject: [ :each | collection includes: each ] thenDo: [ :each | self add: each ].
	collection := desired select: [ :each | collection includes: each ]
]

{ #category : 'copying' }
OPUMLToManyLinks >> second [
	^ collection second
]

{ #category : 'initialization' }
OPUMLToManyLinks >> setOwner: anObject opposite: aSelector [
	owner := anObject.
	oppositeSelector := aSelector
]

{ #category : 'accessing' }
OPUMLToManyLinks >> size [
	^ collection size
]

{ #category : 'accessing' }
OPUMLToManyLinks >> slotSelector [

	^ slotSelector
]

{ #category : 'accessing' }
OPUMLToManyLinks >> slotSelector: aSymbol [

	slotSelector := aSymbol
]

{ #category : 'private' }
OPUMLToManyLinks >> species [
	^ OrderedCollection
]

{ #category : 'ston persistence' }
OPUMLToManyLinks >> stonOn: stonWriter [

	stonWriter writeObject: self
]

{ #category : 'accessing' }
OPUMLToManyLinks >> supersetSelectors [

	^ supersetSelectors
]

{ #category : 'accessing' }
OPUMLToManyLinks >> supersetSelectors: aCollection [

	supersetSelectors := aCollection asArray
]

{ #category : 'adding' }
OPUMLToManyLinks >> uncheckedAdd: anObject [

	(self isUnique and: [ collection includes: anObject ]) ifTrue: [ ^ anObject ].
	collection add: anObject.
	self postAdd: anObject.
	^ anObject
]

{ #category : 'adding' }
OPUMLToManyLinks >> uncheckedRemove: anObject [

	collection remove: anObject ifAbsent: [ ^ self ].
	self postRemove: anObject
]
