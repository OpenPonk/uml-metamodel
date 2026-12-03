"
A Template Signature bundles the set of formal TemplateParameters for a template.
"
Class {
	#name : 'OPUMLTemplateSignature',
	#superclass : 'OPUMLElement',
	#instVars : [
		'parameters',
		'template',
		'ownedParameters'
	],
	#category : 'OpenPonk-UML-Metamodel-CommonStructure',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'CommonStructure'
}

{ #category : 'initialization' }
OPUMLTemplateSignature >> initializeDirectGeneralizations [
	directGeneralizations := {
	}
]

{ #category : 'initialization' }
OPUMLTemplateSignature >> initializeSharedGeneralizations [
	sharedGeneralizations at: #TemplateSignature put: self.
]

{ #category : 'accessing' }
OPUMLTemplateSignature >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameters do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing' }
OPUMLTemplateSignature >> ownedParameters [
	"The formal parameters that are owned by this TemplateSignature."
	^ ownedParameters ifNil: [ ownedParameters := (OPUMLToManyLinks on: self identity opposite: #signature:) slotSelector: #ownedParameters; beComposite; supersetSelectors: #( #parameters ); yourself ]
]

{ #category : 'accessing' }
OPUMLTemplateSignature >> ownedParameters: aTemplateParameter [
	"The formal parameters that are owned by this TemplateSignature."
	self ownedParameters replaceAllWith: aTemplateParameter
]

{ #category : 'accessing' }
OPUMLTemplateSignature >> parameters [
	"The ordered set of all formal TemplateParameters for this TemplateSignature."
	^ parameters ifNil: [ parameters := (OPUMLToManyLinks on: self identity) slotSelector: #parameters; yourself ]
]

{ #category : 'accessing' }
OPUMLTemplateSignature >> parameters: aTemplateParameter [
	"The ordered set of all formal TemplateParameters for this TemplateSignature."
	self parameters replaceAllWith: aTemplateParameter
]

{ #category : 'subsetting' }
OPUMLTemplateSignature >> subsetSelectorsFor: aSlotSelector [
	aSlotSelector == #parameters ifTrue: [ ^ #( #ownedParameters ) ].
	^ #(  )
]

{ #category : 'accessing' }
OPUMLTemplateSignature >> template [
	"The TemplateableElement that owns this TemplateSignature."
	^ template
]

{ #category : 'accessing' }
OPUMLTemplateSignature >> template: aTemplateableElement [
	"The TemplateableElement that owns this TemplateSignature."
	| anOldTemplate |
	anOldTemplate := template.
	template := aTemplateableElement.
	(OPUMLToOneLink on: self identity slot: #template:)
		oppositeToOne: #ownedTemplateSignature:;
		updateFrom: anOldTemplate to: template
]
